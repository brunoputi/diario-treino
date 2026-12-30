// Função "espn" do Supabase: repassa consultas à API pública do ESPN para o navegador.
// Só é usada se o navegador não conseguir falar direto com o ESPN (bloqueio de CORS).
// Publicar: Supabase > Edge Functions > Deploy a new function > Via Editor > nome "espn" > colar este arquivo > Deploy.
const PERMITIDOS = ["site.api.espn.com", "site.web.api.espn.com", "sports.core.api.espn.com"];
const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type, x-client-info",
  "Access-Control-Allow-Methods": "GET, OPTIONS",
};

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS });
  const u = new URL(req.url).searchParams.get("u") || "";
  let alvo: URL;
  try { alvo = new URL(u); } catch { return new Response("url inválida", { status: 400, headers: CORS }); }
  if (alvo.protocol !== "https:" || !PERMITIDOS.includes(alvo.hostname)) {
    return new Response("host não permitido", { status: 403, headers: CORS });
  }
  const r = await fetch(alvo, { headers: { "User-Agent": "Mozilla/5.0", "Accept": "application/json" } });
  return new Response(await r.text(), {
    status: r.status,
    headers: { ...CORS, "Content-Type": "application/json; charset=utf-8", "Cache-Control": "public, max-age=900" },
  });
});
