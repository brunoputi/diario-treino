// Função "dados" do Supabase: repassa as consultas de jogos e minutagem para o navegador.
// Só é usada se o navegador não conseguir falar direto com a fonte (bloqueio de CORS).
// Publicar: Supabase > Edge Functions > Deploy a new function > Via Editor > nome "dados" > colar este arquivo > Deploy.
const PERMITIDOS = ["site.api.espn.com", "site.web.api.espn.com"];
const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, OPTIONS",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type, x-client-info",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS });
  const u = new URL(req.url).searchParams.get("u") || "";
  let alvo: URL;
  try { alvo = new URL(u); } catch { return new Response("url inválida", { status: 400, headers: CORS }); }
  if (alvo.protocol !== "https:" || !PERMITIDOS.includes(alvo.hostname)) {
    return new Response("host não permitido", { status: 403, headers: CORS });
  }
  const h: Record<string, string> = { "User-Agent": "Mozilla/5.0", "Accept": "application/json" };
  const r = await fetch(alvo, { headers: h });
  return new Response(await r.text(), {
    status: r.status,
    headers: { ...CORS, "Content-Type": "application/json; charset=utf-8", "Cache-Control": "public, max-age=900" },
  });
});
