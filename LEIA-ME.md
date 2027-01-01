# Diário de Treino — guia de instalação (custo zero)

Sistema web para registrar treinos técnicos, táticos e físicos, presença e minutos por atleta, jogos, periodização (macro › meso › micro) e gerar relatórios. Funciona no computador e no celular.

**Arquitetura (tudo gratuito):**
- **Site:** GitHub Pages (hospeda o `index.html`).
- **Banco + fotos/vídeos + login:** Supabase, plano Free.
- **Regra importante:** crie o Supabase e o GitHub **no e-mail do cliente**. Assim os dados são dele, você não paga nada e não fica responsável pela conta. Peça para te adicionar como membro (Supabase > Organization > Members) para dar suporte.

Tempo total: ~30 minutos.

---

## 1. Banco de dados (Supabase)

1. supabase.com → *Start your project* → entre com o e-mail de quem vai ser dono dos dados (no cliente: o e-mail do cliente).
2. *New project* → nome (ex.: `diario-clube`), senha do banco forte (guarde), região **South America (São Paulo)** → *Create*. Espere ficar verde (~2 min).
3. **SQL Editor** → *New query* → cole todo o `schema.sql` → **Run**. Deve terminar em *Success. No rows returned*.
4. **Authentication › Sign In / Providers** → *Email* → **desligue "Allow new users to sign up"** → *Save*. Sem isso, qualquer pessoa com o link cria conta e vê os dados.
5. **Authentication › Users** → *Add user › Create new user* → e-mail e senha de cada pessoa da comissão, marcando **Auto Confirm User**.
6. **Authentication › URL Configuration** → *Site URL* = endereço do site (passo 2.5).
7. **Project Settings › API Keys** → copie a **Publishable key** (`sb_publishable_…`). Se o projeto só mostrar *Legacy API Keys*, clique em *Create new API keys*. Copie também a **Project URL** (Project Settings › Data API, ou o botão *Connect*). **Nunca** use a *Secret key* nem a antiga `service_role` no site.
8. Para dar suporte: *Organization › Team › Invite* o seu e-mail com o papel **Developer** (não Owner nem Administrator: o plano grátis conta 2 projetos por pessoa que é Owner/Administrator).

## 2. Site (GitHub Pages)

1. github.com → *New repository* → nome (ex.: `diario-clube`), **Public** → *Create*.
2. *Add file › Upload files* → envie `index.html`, `corpo.jpg`, `schema.sql`, `config.js`, a pasta `.github` e a pasta `supabase` → *Commit*.
3. Edite o `config.js` no próprio GitHub (ícone de lápis): `url` = Project URL, `key` = Publishable key, `nome`, `escudo`, `cor`. As outras linhas vêm prontas do painel do sistema mãe (botão **config.js** do cliente).
4. *Settings › Pages* → *Source: Deploy from a branch* → `main` / `/ (root)` → *Save*.
5. Em 1–2 min o site fica em `https://USUARIO.github.io/NOME-DO-REPOSITORIO/`.
6. *Settings › Actions › General › Workflow permissions* → **Read and write permissions** → *Save* (as atualizações automáticas precisam salvar arquivos).

## 3. Definir o trabalho (time, treinador, escudo, cores)

No sistema: **Trabalhos › Editar dados** (ou toque no escudo no alto do menu) → informe o treinador, a comissão e use **Buscar time** → digite o nome (ex.: "Athletico") → escolha a equipe certa. A linha abaixo do nome separa profissional, sub-20 e feminino.
O escudo e a cor do clube passam a valer no sistema inteiro. Nome, cor e escudo podem ser ajustados à mão na mesma tela.

## 4. Fonte dos jogos e da minutagem

A tela **Minutagem** e o botão **Jogos › Sincronizar jogos** buscam os jogos do time em **todas as competições** (liga, copa, continental), a partir da data escolhida, e calculam os minutos de cada atleta **com acréscimos**: relacionado, titular, entrou, não jogou, minutos e % dos minutos possíveis.

A fonte é a **ESPN**: grátis, sem cadastro e sem chave. Cobre as principais ligas e copas do mundo, incluindo Paulista, Carioca, Gaúcho e Mineiro.

**Competição sem cobertura (ex.: Paranaense):** lance o jogo em **Jogos › Novo jogo** e use a **Súmula rápida**: marque titulares e banco, as substituições e expulsões (minuto + acréscimo) e os acréscimos de cada tempo. Os minutos de todos são calculados na hora, do mesmo jeito que na sincronização.

O navegador pode bloquear o acesso direto às fontes. Para garantir, publique a função de apoio no Supabase (uma vez, ~3 min):
1. Supabase › **Edge Functions** › *Deploy a new function* › **Via Editor**.
2. Nome: `dados` (exatamente assim).
3. Apague o código de exemplo, cole o conteúdo de `supabase/functions/dados/index.ts` › **Deploy**.

**Como os minutos são contados:** pela escalação e pelas substituições e expulsões da súmula, com a duração real de cada tempo. Quando a súmula não marca o fim do tempo, o acréscimo é estimado pelo último lance registrado (o sistema avisa quantos jogos ficaram estimados).

## 5. Evitar a pausa do plano gratuito

O Supabase Free pausa o projeto após ~7 dias sem uso (ex.: férias). O arquivo `.github/workflows/manter-ativo.yml` faz um "ping" a cada 3 dias:
- No repositório: *Settings › Secrets and variables › Actions › New repository secret*:
  - `SUPABASE_URL` = Project URL
  - `SUPABASE_KEY` = Publishable key (`sb_publishable_…`)
- *Actions* → *Manter Supabase ativo* → *Run workflow* para testar (deve ficar verde).

Se mesmo assim pausar: entrar no painel do Supabase e clicar em *Restore* — nada é perdido.

## 6. No celular

Abra o endereço no Safari/Chrome → *Compartilhar › Adicionar à Tela de Início*. Vira um "app". O botão **📷 Foto / vídeo** abre a câmera direto.

---


## 7. Questionário por link (bem-estar e PSE dos atletas)

Precisa do Supabase (passos 1 e 2) — o plano gratuito basta.
1. Rode de novo o `schema.sql` mais recente no **SQL Editor** (pode rodar por cima: ele não apaga dados). Ele cria as duas funções que o link usa.
2. No sistema: **Performance › Questionário por link › Criar o link** → **Copiar** → mande no grupo dos atletas.
3. O atleta abre no celular, escolhe o idioma (português, espanhol, inglês ou francês), toca no nome e responde. O celular lembra o nome e o idioma nas próximas vezes.
4. Antes do treino: bem-estar (sono, estresse e cansaço de 1 a 7; dor de 0 a 7 e onde dói). Depois do treino: PSE (0 a 10). A resposta cai no dia e no atleta; se ele responder de novo no mesmo dia, vale a última.
5. Se o link vazar: **Gerar link novo** (o antigo para de funcionar).

O link só mostra os nomes do elenco e grava respostas; não dá acesso a mais nada. A chave que vai no link é a *anon public*, feita para ficar pública.


## 8. Login, senhas e administradores

- A tela de login aparece sozinha quando o `config.js` tem o Supabase. Nome, escudo e cor do clube na tela de login: preencha `nome`, `escudo` (endereço da imagem) e `cor` no `config.js`.
- **Trocar a própria senha:** Ajustes › Minha conta (pede a senha atual).
- **Esqueceu a senha:** o e-mail grátis do Supabase só entrega para quem é da equipe do projeto no Supabase (e no máximo 2 por hora). Por isso o caminho padrão é: um **administrador** entra em Ajustes › Usuários › **Definir senha** e passa a senha provisória; a pessoa troca depois em Minha conta. Sem depender de e-mail.
- **Administrador:** o primeiro a clicar em Ajustes › Usuários › *Tornar-me administrador*; ele pode nomear outros.
- **Incluir alguém:** Supabase › Authentication › Users › *Add user* (marque *Auto Confirm User*).
- Opcional, para o "Esqueci a senha" mandar e-mail a qualquer pessoa: configurar um SMTP grátis (ex.: Brevo) em Supabase › Authentication › Emails › SMTP Settings e pôr `emailSenha: true` no `config.js`.

## 9. Sistema mãe e sistemas ativos

- **Sistema mãe:** este repositório (`brunoputi/diario-treino`, ramo `main`). Todas as mudanças entram aqui primeiro e podem ser testadas em https://brunoputi.github.io/diario-treino/ (modo demonstração).
- **Aprovação:** quando uma versão é aprovada, ela passa para o ramo `estavel`. Só o que está em `estavel` chega aos clubes.
- **Sistema ativo (cada clube):** um repositório próprio com GitHub Pages, o seu `config.js` (Supabase do clube) e o arquivo `cliente/atualizar-do-sistema-mae.yml` copiado para `.github/workflows/`. Todo dia ele traz a versão aprovada; ou na hora, em Actions › *Atualizar do sistema mãe* › *Run workflow*. O `config.js` do clube nunca é sobrescrito.
- Quando a versão nova pede banco novo, Ajustes mostra "Banco desatualizado": rode o `schema.sql` no Supabase do clube (não apaga dados).

### 9.1 Painel do sistema mãe (clientes, teste, bloqueio, módulos, marca)

1. No site do sistema mãe, o `config.js` tem `mae: true` e o Supabase **seu** (o do sistema mãe, não o de um cliente). Rode o `schema.sql` nele.
2. Aparece no menu **Sistema mãe**. Ali: **Novo cliente** (clube, treinador, escolinha…), **Bloquear/Liberar**, **+7 / +30 dias de teste**, **Tornar ativo**, **Editar** (marca que aparece no sistema deles: nome do sistema, nome do cliente, logo e cor; e quais módulos ficam liberados) e **config.js** (gera o arquivo pronto do site do cliente).
3. **Módulos em evolução:** marque o que ainda está sendo construído. Fica desligado em todos os clientes, menos nos que você liberar um a um.
4. O site do cliente consulta a licença ao abrir. Bloqueado ou teste vencido: aparece a tela "Acesso suspenso" com a sua mensagem e o seu contato; **os dados não são apagados**. Se o sistema mãe estiver fora do ar, o site do cliente continua funcionando com a última resposta por até 15 dias.
5. **Ver exemplos de tudo:** abre o sistema com `?demo=1` (dados fictícios de cartões e suspensões, GPS por atividade, bem-estar com dor repetida, PSE, DM). Fica só no navegador e nunca mistura com dados reais.

**Limite honesto:** o bloqueio é feito pelo próprio site. Se o repositório do site estiver na conta do cliente, quem entende de código consegue tirar a consulta. Para o bloqueio valer de verdade, o repositório do site (GitHub Pages) deve ficar na **sua** conta; o Supabase com os dados pode continuar no e-mail do cliente.

### 9.2 Bloquear alguém da comissão

Ajustes › Usuários › **Bloquear** (só administrador). A pessoa não consegue mais entrar nem renovar o acesso; **Liberar** desfaz. Precisa do `schema.sql` versão 4.

## 7.1 GPS pelo CSV (cada atividade separada)

Exporte do GPS o relatório CSV do treino ou do jogo (o "ctr-report", com as colunas Player Name, Period Name…) e arraste em Performance › Importar. Pode ser vários de uma vez.
- O sistema lê cada atividade (Rondo, JR 5v5, 1T, 2T…) e o total da sessão. No **jogo**, os aquecimentos ficam guardados mas **fora do total** do dia (dá para marcar ao importar). Dois arquivos no mesmo dia (ex.: fisio de manhã e treino à tarde) somam.
- **Métricas:** botão Métricas na aba GPS escolhe as colunas e os cartões de leitura rápida (DT, MPM, HSR, % HSR, sprint, nº sprints, vel. máx., ACC/DCC, RHIE, Player Load, faixas de velocidade etc.).
- **Atividades:** liga cada atividade do GPS à tarefa da sessão; o resultado aparece dentro da sessão, na tarefa.
- Nomes como "Zapelli B." são reconhecidos pelo elenco; os que não forem, você escolhe uma vez e o sistema aprende.

## 7.2 PSE pelo PDF do clube

O PDF de PSE do clube é uma imagem (não tem texto). O sistema acha a tabela "PSE individual por dia", lê os números pela cor e pelo desenho e mostra tudo para **conferir antes de salvar** (casas com borda amarela = leitura menos segura). Precisa de internet na primeira leitura (baixa o leitor de imagem).

## 10. Para os dados nunca se perderem

1. **Lixeira:** nada que se apaga no sistema some; vai para Ajustes › Lixeira e pode ser restaurado.
2. **Backup diário automático:** crie um repositório **privado** (ex.: `diario-backup-clube`), copie `cliente/backup-diario.yml` para `.github/workflows/` e cadastre os segredos `SUPABASE_URL`, `SUPABASE_KEY`, `BACKUP_EMAIL`, `BACKUP_SENHA` (crie um usuário só para o backup). Todo dia o banco inteiro é copiado; o histórico guarda cada dia e há uma cópia por mês.
3. **Nunca pausar:** o `manter-ativo.yml` (seção 5). Mesmo pausado, o Supabase guarda os dados e permite restaurar.
4. **Backup manual:** Ajustes › Backup › Exportar, uma vez por mês, guardado fora (Drive, e-mail).
Fotos e vídeos ficam no Storage do Supabase e não entram no backup diário (só os dados).

## Uso no dia a dia (fluxo recomendado)

1. **Trabalhos** → time, treinador e comissão. **Modelo de jogo** → monte momentos, princípios e subprincípios, com descrição e comportamentos-chave de cada um ("Ver documento" gera a versão para imprimir). **Ajustes** → categorias e tipos de sessão.
2. **Minutagem › Salvar jogos e elenco no sistema** cadastra o elenco automaticamente. Alternativa: **Elenco › Colar lista** (`número; nome; posição`).
3. **Tarefas** → monte o banco de exercícios. Momento, princípio e subprincípio vêm do modelo de jogo em listas encadeadas ("Outro (digitar)" para casos fora do modelo).
4. **Periodização** → crie o macrociclo da temporada → mesociclos → **"Gerar semanas automaticamente"** cria os microciclos.
5. **Sessões** → planeje (status *planejada*); depois do treino, ajuste quem faltou, minutos reais e marque *realizada*. Use **Duplicar** para repetir sessões parecidas.
6. **Jogos** → placar e minutagem.
7. **Relatórios** → escolha o ciclo ou o período → Imprimir/PDF, CSV para Excel.

**Como os minutos são contados:** cada tarefa tem uma duração; todos os presentes recebem essa duração. Para quem fez menos (ex.: saiu no meio), abra "minutos individuais" e ajuste. O relatório mostra, por atleta: sessões participadas / realizadas (%), minutos, e por categoria (ex.: "Bola parada: 28 de 32 sessões · 88% · 410 min").

Só sessões com status **realizada** e jogos com placar entram nos relatórios.

---

## Limites do plano gratuito (o que vigiar)

| Recurso | Limite Free | Na prática |
|---|---|---|
| Banco de dados | 500 MB | Texto ocupa pouco: anos de sessões cabem com folga |
| Fotos e vídeos | **1 GB** no total, 50 MB por arquivo | Fotos são comprimidas automaticamente (~250 KB). **Vídeo enche rápido**: 1 min de vídeo de celular ≈ 100 MB |
| Tráfego | 5 GB/mês | Assistir vídeos hospedados no Supabase consome isso |
| Pausa | após 1 semana sem uso | Resolvido pelo passo 3 |
| Backup automático | não incluso | Use *Ajustes › Exportar backup* 1×/mês |

**Recomendação para vídeos:** suba no YouTube como *Não listado* (ou Google Drive) e use **"Adicionar link"**. Upload direto só para clipes curtos. Se o clube quiser tudo dentro do sistema, o plano Pro do Supabase (US$ 25/mês, 100 GB) resolve sem mudar nada no código — o cliente paga, não você.

**Privacidade:** as fotos/vídeos ficam em pasta pública com endereço aleatório (impossível de adivinhar, mas quem tiver o link acessa). Os dados (atletas, sessões) exigem login.

## Troca de treinador ou de time

**Trabalhos › Iniciar novo trabalho**: o trabalho atual é arquivado com tudo (sessões, jogos, elenco, relatórios) e um novo começa. Dá para levar o modelo de jogo, o banco de tarefas e, se o time for o mesmo, o elenco. Os trabalhos antigos ficam no histórico e abrem com um toque.

## Backup e migração
- *Ajustes › Exportar backup* gera um `.json` com tudo; *Importar backup* restaura.
- O sistema também roda sem Supabase (modo local, num navegador só) — útil para demonstração.
