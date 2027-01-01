// Sistema mãe › Liberar versão aos clientes (botão no painel).
// Só responde a quem está logado no sistema mãe e está na lista de administradores (Ajustes).
// Precisa do segredo GITHUB_TOKEN_LIBERAR em Edge Functions › Secrets do sistema mãe:
// um token "fine-grained" do GitHub com Contents (read/write) e Actions (read/write)
// nos repositórios do sistema mãe e dos clientes. Nunca no código, no site ou no chat.
import { createClient } from "npm:@supabase/supabase-js@2";

const DONO = "brunoputi", MAE = "diario-treino", RAMO = "estavel";
const WF = "atualizar-do-sistema-mae.yml";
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
const versaoDe = (html: string) => ({
  versao: (html.match(/const VERSAO='([^']*)'/) || [])[1] || "?",
  schema: Number((html.match(/const SCHEMA_V=(\d+)/) || [])[1] || 0),
});
// repositório do cliente: campo "repo" (dono/nome) ou tirado do site do GitHub Pages
const repoDe = (l: any) => {
  if (l.repo) return String(l.repo).replace(/^https?:\/\/github\.com\//, "").replace(/\/$/, "");
  const m = String(l.site || "").match(/^https?:\/\/([^.]+)\.github\.io\/([^/?#]+)/i);
  return m ? `${m[1]}/${m[2]}` : "";
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return resp({ ok: true });
  try {
    const mae = createClient(Deno.env.get("SUPABASE_URL")!, chaveServidor(), { auth: { persistSession: false } });
    const tok = (req.headers.get("Authorization") || "").replace(/^Bearer\s+/i, "");
    const { data: u, error: eu } = await mae.auth.getUser(tok);
    if (eu || !u?.user?.email) return resp({ erro: "Faça login no sistema mãe." }, 401);
    const { data: cfg } = await mae.from("registros").select("dados").eq("tipo", "config").limit(1).maybeSingle();
    const admins = ((cfg?.dados?.admins || []) as string[]).map((x) => x.toLowerCase());
    if (!admins.includes(u.user.email.toLowerCase())) return resp({ erro: "Só administradores do sistema mãe." }, 403);

    const gh = Deno.env.get("GITHUB_TOKEN_LIBERAR");
    const api = async (path: string, init: RequestInit = {}) => {
      const r = await fetch("https://api.github.com" + path, { ...init, headers: { Accept: "application/vnd.github+json", Authorization: `Bearer ${gh}`, "X-GitHub-Api-Version": "2022-11-28", "User-Agent": "diario-mae", ...(init.headers || {}) } });
      const t = await r.text(); let j: any = {}; try { j = t ? JSON.parse(t) : {}; } catch { j = { message: t }; }
      if (!r.ok) throw new Error(`GitHub ${r.status}: ${j.message || t}`);
      return j;
    };
    const arquivo = async (ref: string) => {
      const r = await fetch(`https://raw.githubusercontent.com/${DONO}/${MAE}/${ref}/index.html?t=${Date.now()}`);
      return r.ok ? versaoDe(await r.text()) : { versao: "?", schema: 0 };
    };
    const b = await req.json().catch(() => ({}));
    const { data: lics } = await mae.from("registros").select("id,dados").eq("tipo", "licenca");
    const clientes = (lics || []).map((l: any) => ({ id: l.id, cliente: l.dados?.cliente || l.id, status: l.dados?.status || "", repo: repoDe(l.dados || {}), versao: l.dados?.versao || "", visto: l.dados?.visto || "" }));
    const logId = "liberacoes";
    const lerLog = async () => ((await mae.from("registros").select("dados").eq("id", logId).maybeSingle()).data?.dados?.itens || []) as any[];

    if (b.acao === "status") {
      const [teste, lib] = await Promise.all([arquivo("main"), arquivo(RAMO)]);
      return resp({ ok: true, token: !!gh, teste, liberada: lib, clientes, historico: (await lerLog()).slice(0, 10) });
    }
    if (!gh) return resp({ erro: "Falta o segredo GITHUB_TOKEN_LIBERAR no sistema mãe.", falta: "token" }, 400);

    if (b.acao === "liberar" || b.acao === "voltar") {
      const antes = (await api(`/repos/${DONO}/${MAE}/git/ref/heads/${RAMO}`)).object.sha as string;
      let alvo: string;
      if (b.acao === "liberar") alvo = (await api(`/repos/${DONO}/${MAE}/git/ref/heads/main`)).object.sha;
      else {
        const log = await lerLog();
        alvo = log[0]?.antes;
        if (!alvo) return resp({ erro: "Não há versão anterior registrada para voltar." }, 400);
      }
      if (alvo === antes && b.acao === "liberar") return resp({ erro: "Essa versão já está liberada." }, 400);
      await api(`/repos/${DONO}/${MAE}/git/refs/heads/${RAMO}`, { method: "PATCH", body: JSON.stringify({ sha: alvo, force: b.acao === "voltar" }) });
      const v = await arquivo(alvo);
      // avisa cada cliente ativo ou em teste para buscar agora (senão busca sozinho às 05:41)
      const res: any[] = [];
      for (const c of clientes.filter((c) => c.repo && ["ativo", "teste"].includes(c.status))) {
        try { await api(`/repos/${c.repo}/actions/workflows/${WF}/dispatches`, { method: "POST", body: JSON.stringify({ ref: "main" }) }); res.push({ cliente: c.cliente, ok: true }); }
        catch (e) { res.push({ cliente: c.cliente, ok: false, erro: String((e as Error).message) }); }
      }
      const log = await lerLog();
      log.unshift({ quando: new Date().toISOString(), quem: u.user.email, acao: b.acao, versao: v.versao, schema: v.schema, antes, depois: alvo });
      await mae.from("registros").upsert({ id: logId, tipo: "liberacao", dados: { id: logId, itens: log.slice(0, 30) } });
      return resp({ ok: true, versao: v.versao, schema: v.schema, clientes: res });
    }
    return resp({ erro: "Ação desconhecida." }, 400);
  } catch (e) {
    return resp({ erro: String((e as Error)?.message || e) }, 500);
  }
});
