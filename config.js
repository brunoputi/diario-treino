/* Configuração deste site. Cada sistema ativo (cada clube) tem o seu config.js;
   a atualização vinda do sistema mãe NUNCA mexe neste arquivo.
   url e key: Supabase › Project Settings › API (Project URL e chave "anon public").
   Vazio = modo local / demonstração (dados só no navegador).
   nome, escudo e cor: aparecem na tela de login (opcional).
   emailSenha: true só depois de configurar um SMTP próprio no Supabase (ver LEIA-ME, seção 8). */
window.DT_CONFIG = { url: '', key: '', nome: '', escudo: '', cor: '', emailSenha: false };
