// Sistema mãe › Usuários dos clientes.
// Só responde a quem está logado no sistema mãe e está na lista de administradores (Ajustes).
// A Secret key de cada cliente fica em Edge Functions › Secrets do sistema mãe, com o nome
// CLIENTE_<ID DA LICENÇA EM MAIÚSCULAS> (ex.: CLIENTE_LIC_ODAIR). Nunca no código nem no banco.
import { createClient } from "npm:@supabase/supabase-js@2";

const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const resp = (b: unknown, s = 200) => new Response(JSON.stringify(b), { status: s, headers: { ...CORS, "Content-Type": "application/json" } });
const chaveServidor = () => {
  const legado = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (legado) return legado;
  try { const o = JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") || "{}"); return Object.values(o)[0] as string; } catch { return ""; }
};
const nomeSegredo = (id: string) => "CLIENTE_" + id.toUpperCase().replace(/[^A-Z0-9]/g, "_");

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return resp({ ok: true });
  try {
    const URL_MAE = Deno.env.get("SUPABASE_URL")!;
    const mae = createClient(URL_MAE, chaveServidor(), { auth: { persistSession: false } });
    // 1) quem chama: logado no sistema mãe e administrador
    const tok = (req.headers.get("Authorization") || "").replace(/^Bearer\s+/i, "");
    const { data: u, error: eu } = await mae.auth.getUser(tok);
    if (eu || !u?.user?.email) return resp({ erro: "Faça login no sistema mãe." }, 401);
    const { data: cfg } = await mae.from("registros").select("dados").eq("tipo", "config").limit(1).maybeSingle();
    const admins = ((cfg?.dados?.admins || []) as string[]).map((x) => x.toLowerCase());
    if (!admins.includes(u.user.email.toLowerCase())) return resp({ erro: "Só administradores do sistema mãe." }, 403);
    // 2) qual cliente
    const b = await req.json().catch(() => ({}));
    const { data: lic } = await mae.from("registros").select("id,dados").eq("tipo", "licenca").eq("id", b.cliente || "").maybeSingle();
    if (!lic) return resp({ erro: "Cliente não encontrado." }, 404);
    const url = String(lic.dados?.supaUrl || "").replace(/\/rest\/v1\/?$/, "").replace(/\/$/, "");
    const seg = nomeSegredo(lic.id);
    const chave = Deno.env.get(seg);
    if (!url) return resp({ erro: "Falta a Project URL do Supabase do cliente (Editar cliente).", falta: "url" }, 400);
    if (!chave) return resp({ erro: `Falta a Secret key do cliente no segredo ${seg}.`, falta: "chave", segredo: seg }, 400);
    const cli = createClient(url, chave, { auth: { persistSession: false, autoRefreshToken: false } });
    const adminsCli = async () => {
      const { data } = await cli.from("registros").select("id,dados").eq("tipo", "config").limit(1).maybeSingle();
      return data;
    };
    const achar = async (email: string) => {
      for (let p = 1; p < 20; p++) {
        const { data, error } = await cli.auth.admin.listUsers({ page: p, perPage: 200 });
        if (error) throw error;
        const x = data.users.find((y) => (y.email || "").toLowerCase() === email.toLowerCase());
        if (x) return x;
        if (data.users.length < 200) break;
      }
      return null;
    };
    const email = String(b.email || "").trim().toLowerCase();
    switch (b.acao) {
      case "listar": {
        const { data, error } = await cli.auth.admin.listUsers({ page: 1, perPage: 500 });
        if (error) throw error;
        const c = await adminsCli();
        const adm = ((c?.dados?.admins || []) as string[]).map((x) => x.toLowerCase());
        return resp({ ok: true, usuarios: data.users.map((x) => ({ email: x.email, criado: x.created_at, ultimo: x.last_sign_in_at, bloqueado: !!(x.banned_until && new Date(x.banned_until) > new Date()), adm: adm.includes((x.email || "").toLowerCase()) })).sort((a, z) => String(a.email).localeCompare(String(z.email))) });
      }
      case "criar": {
        if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) return resp({ erro: "E-mail inválido." }, 400);
        if (String(b.senha || "").length < 8) return resp({ erro: "A senha precisa de pelo menos 8 caracteres." }, 400);
        const { error } = await cli.auth.admin.createUser({ email, password: b.senha, email_confirm: true });
        if (error) return resp({ erro: /already|registered|exists/i.test(error.message) ? "Esse e-mail já tem acesso." : error.message }, 400);
        if (b.adm) { const c = await adminsCli(); if (c) await cli.from("registros").update({ dados: { ...c.dados, admins: [...new Set([...(c.dados.admins || []), email])] } }).eq("id", c.id); }
        return resp({ ok: true });
      }
      case "bloquear": {
        const x = await achar(email); if (!x) return resp({ erro: "Usuário não encontrado." }, 404);
        const { error } = await cli.auth.admin.updateUserById(x.id, { ban_duration: b.bloq ? "876000h" : "none" });
        if (error) throw error; return resp({ ok: true });
      }
      case "senha": {
        if (String(b.senha || "").length < 8) return resp({ erro: "A senha precisa de pelo menos 8 caracteres." }, 400);
        const x = await achar(email); if (!x) return resp({ erro: "Usuário não encontrado." }, 404);
        const { error } = await cli.auth.admin.updateUserById(x.id, { password: b.senha });
        if (error) throw error; return resp({ ok: true });
      }
      case "excluir": {
        if (email === u.user.email.toLowerCase()) return resp({ erro: "Você não pode excluir o próprio acesso de suporte." }, 400);
        const x = await achar(email); if (!x) return resp({ erro: "Usuário não encontrado." }, 404);
        const { error } = await cli.auth.admin.deleteUser(x.id);
        if (error) throw error;
        const c = await adminsCli();
        if (c && Array.isArray(c.dados?.admins)) await cli.from("registros").update({ dados: { ...c.dados, admins: (c.dados.admins as string[]).filter((y) => y.toLowerCase() !== email) } }).eq("id", c.id);
        return resp({ ok: true });
      }
      case "adm": {
        const c = await adminsCli();
        if (!c) return resp({ erro: "O sistema do cliente ainda não foi aberto nenhuma vez (sem configuração)." }, 400);
        const l = new Set(((c.dados.admins || []) as string[]).map((y) => y.toLowerCase()));
        b.on ? l.add(email) : l.delete(email);
        const { error } = await cli.from("registros").update({ dados: { ...c.dados, admins: [...l] } }).eq("id", c.id);
        if (error) throw error; return resp({ ok: true });
      }
      default: return resp({ erro: "Ação desconhecida." }, 400);
    }
  } catch (e) {
    return resp({ erro: String((e as Error)?.message || e) }, 500);
  }
});
