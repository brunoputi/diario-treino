# Histórico de versões

## 5.18
- Menu reorganizado: Hoje (Início, Calendário, Sessões, Jogos, Documentos), Atletas (Elenco, Disponibilidade, Performance, DM), Planejamento, Análise (Comparações, Minutagem, Relatórios) e Gestão (Trabalhos, Sistema mãe, Ajustes).
- Documentos: nova tela para salvar os arquivos de cada dia (relatórios, PDFs, planilhas, fotos, vídeos e links), com busca, tipo e arquivo por dia; mostra também os arquivos das sessões do dia. Ficam no Supabase Storage, balde "midia", pasta documentos/ano/mês/dia.
- Minutagem dentro do sistema (Comparações › Minutagem e menu Minutagem), com o desenho do projeto Minutagem: Elenco, Comparar atletas e Posição entre times. Fontes: ESPN com todas as competições do time (Brasileirão, Copa do Brasil, Libertadores, Sul-Americana, estaduais…), jogos lançados no sistema e a coleta do Brasileirão com todos os times. A busca de outro time e a importação do ESPN ficaram em "Outro time / importar".
- Performance › Prontidão pós-jogo (24, 48 e 72 h): % de recuperação igual à planilha do clube (sono, cansaço, dor, carga do jogo, carga da semana, CK e termografia, com os mesmos pesos e faixas). CK e termografia se lançam no cartão.
- Bem-estar: % de cansaço do dia × média dos 7 dias anteriores ("aumentado / controlado / reduzido", faixas em Ajustes), como no relatório do clube.
- Questionário em 0–10: o sistema converte as respostas para a escala de 7 antes de comparar com os limites e com a média do atleta; não precisa mexer nas faixas. Schema v7 guarda a escala de cada resposta.
- Ajustes em abas (Equipe e grupos, Métricas e alertas, Questionário, Aparência, Dados e acesso, Lixeira, Sobre).
- Calendário: nomes das sessões quebram linha em vez de cortar. Sessão aberta: faixa com o GPS médio (distância, alta intensidade, sprint, m/min, vel. máx., acelerações).
- Periodização: linhas mais limpas (título, datas e tema separados, números em etiquetas, V/E/D coloridos) e seta que gira ao abrir.

## 5.17
- Início: o semáforo mostra só atletas aptos (DM e transição ficam numa linha abaixo, com cartão ao passar o mouse). Bem-estar com sono, estresse e cansaço em ícones; dor com o local e "N de J dias com dor"; PSE como % de variação da carga da semana (no lugar da aguda:crônica). Passar o mouse no nome abre um mini-cartão (situação, lesão e retorno, bem-estar, PSE, GPS e última observação).
- Sessão: vários grupos por tarefa (ex.: recuperação G1 e treino G2+G3+G4); ausência puxa o motivo e a previsão de retorno da lesão ativa do DM; campos alinhados.
- Sessões: semana inteira numa tela (sem rolagem lateral), média de GPS no cartão; ao abrir a sessão, tabela de atletas com GPS e PSE, por sessão ou por atividade, e os documentos salvos.
- Jogos: placar com o mandante primeiro e "(casa/fora)" em todo o sistema.
- Periodização: ciclos recolhem e expandem (o atual abre sozinho), com sessões, minutos, V/E/D, gols e lesões de cada ciclo.
- Disponibilidade: disponíveis do dia por posição numa tela; mapa com cores mais leves, meses em cima, DM "em tratamento" e transição separados, % com 1 casa; clique no cabeçalho para ordenar (vale para as tabelas do sistema).
- Questionário: peso, braço/antebraço/mão na frente e atrás, escala de 0–7 ou 0–10 e botão "Dor geral"; opções em Ajustes › Questionário. Cada atleta responde com o próprio nome pelo link.
- GPS: visão em barras (uma métrica, atletas ordenados, linha da média do elenco) além da tabela; barras da semana sem texto sobreposto; calendário do seletor de dia consertado.
- Ficha do atleta: escolher a métrica das tabelas de maiores valores (jogos e treinos).
- Comparações: nova aba "Atletas escolhidos" (GPS lado a lado, em jogo por 90′ ou em treino, 14 a 120 dias).
- PSE: página dividida em abas (Respostas do dia, Longitudinal, Carga e aguda:crônica, Gráficos).
- Importar: lê o PDF de bem-estar em cartões do clube (Power BI): % da média, cansaço, sono, dor (PSD) e local. As notas de sono/estresse/cansaço não vêm nesse PDF, então o cartão mostra a classificação do relatório.
- Comparações › Minutagem: as abas Elenco, Comparar atletas e Posição entre times do projeto Minutagem (sem "Último jogo"), com duas fontes: jogos lançados no sistema (qualquer competição) ou a coleta do ESPN do Brasileirão (todos os times).
- Ajustes: bloco "Métricas e alertas" e atalhos no topo para cada seção.
- Exemplos: observações de atletas na última sessão (aparecem no Início).

## 5.16
- Semáforo do Início mais compacto (linhas baixas, foto menor, texto da dor completo) e GPS por variação da semana: % dos últimos 7 dias × os 7 anteriores, treinos e jogos, em várias métricas (escolhidas em Ajustes). Faixas de atenção/alerta em Ajustes (padrão 20% e 40%, para mais ou para menos).
- Ajustes › Métricas em destaque: escolher as métricas da variação da semana (Início) e da colocação (ficha do atleta).
- Ficha do atleta: colocação por métrica em jogo (por 90′) e em treino, com o valor dele, o do 1º colocado (nome) e a média; botão "Mesma posição" para comparar só com quem joga na posição dele; metas da semana com barra de progresso.
- Comparações: filtro por posição em Jogos escolhidos; na aba Atleta, "Comparar com a mesma posição" e coluna do 1º colocado.
- Metas de treino por coeficiente (no lugar de metas de jogo): meta da semana de treinos = coeficiente × maior valor em jogo ou média dos jogos do próprio atleta (jogos de 60′ ou mais), por métrica e, se quiser, por posição. Tabela da semana com % cumprido.
- Exemplos: treinos com alta intensidade e sprint mais realistas; metas de exemplo.

## 5.15
- Início: tabela-semáforo no lugar dos cartões (uma linha por atleta: situação, bem-estar, dor, PSE e GPS aguda:crônica, último GPS; quem tem problema sobe; "Com atenção" ou "Todos").
- Sessões: observações por atleta (atleta, tipo e texto); aparecem no Início como "Observações para checar" no dia seguinte e na ficha do atleta.
- Sessões: clicar no cartão abre a sessão completa para ler (tarefas com objetivo, regras, espaço, séries, GPS de cada tarefa, ausências, observações); "Editar sessão" abre o editor. Texto das tarefas sem cortes.
- Menu: "PSE e carga" saiu (era o mesmo que Performance › PSE). Novo item "Comparações".
- Ficha do atleta em abas (Resumo, Jogos, GPS/bem-estar/PSE, Saúde e disciplina, Observações); destaques de GPS (maior distância em jogo e em treino, velocidade máxima), colocação no grupo (jogo por 90′) e as 5 maiores distâncias em jogos e treinos.
- Comparações: jogos escolhidos (tabela atleta × jogo, cores contra a média do próprio atleta, média do grupo, ranking), Atleta (último jogo × média, pico, grupo, colocação e meta da posição) e Metas por posição (em branco = média da posição nos últimos 12 jogos).
- GPS de jogo e de treino no mesmo dia ficam separados nas comparações (só os arquivos marcados como jogo contam como jogo).
- Exemplos: GPS de jogo varia por posição (goleiro corre menos, laterais e extremos têm mais alta intensidade).

## 5.14
- Início: cartões de atenção novos (foto, selo Alerta/Atenção, uma linha por fonte com ícone e o valor em destaque); quem só está com carga abaixo da faixa vai para uma faixa compacta.
- Sessões: cada semana numa linha só, segunda a domingo, com o jogo no dia e "folga" nos dias vazios.
- Cartões: histórico mostra o adversário e, passando o mouse, o jogo (placar, data, competição, minuto); clique abre o jogo.
- Bem-estar: cartões do mesmo tamanho, ícones discretos para sono, estresse, cansaço e dor; clicar no atleta abre uma janela com o gráfico e os últimos dias (a tela não pula mais).
- GPS: cartões numa linha, tabela mais limpa, dia escolhido num calendário (também no bem-estar e na PSE), e "Colunas do seu GPS" em Métricas para dizer qual coluna de cada fornecedor é qual métrica.
- Questionário por link: prévia de como o atleta vê (bem-estar e PSE), funciona também na demonstração.
- Ficha do atleta: seção Monitoramento com bem-estar, PSE/carga e GPS do período.
- DM: imagem do corpo embutida no sistema (vem de fábrica); gráfico da região com tamanho certo e lista mais legível.
- Exemplos: temporada de 26 semanas (amistosos, Estadual, Série B e Copa do Brasil no meio da semana), escudos, 20 lesões variadas, cartões em vários jogos.

## 5.13
- Sistema mãe sempre com todos os módulos. Causa: os sites dos clientes ficam no mesmo endereço (brunoputi.github.io) e o sistema mãe lia a licença guardada pelo site do cliente. Agora cada cliente guarda suas preferências com prefixo próprio, e a Conexão manual só vale em site sem config.js.
- Fotos: ao enviar foto de atleta, treinador ou comissão abre "Enquadrar foto" (arrastar + zoom, círculo de guia); botão "Ajustar" para fotos já enviadas. Fotos da ESPN aproximadas no rosto.
- Ajustes: "Trocar minha senha" abre numa janela (sem campos de senha à vista); cliente que não é administrador não vê o painel Usuários.
- Trabalhos: excluir trabalho arquivado vazio (vai para a Lixeira).
- Sistema mãe: "Criar dados de exemplo aqui" (trabalho EXEMPLO com todos os setores, marcado) e "Apagar dados de exemplo".

## 5.12
- Sistema mãe › Versões: botão "Liberar vX aos clientes" (passa a versão ao ramo estável e manda cada cliente ativo atualizar na hora), "Voltar à anterior" e histórico. Avisa quando a versão precisa de banco novo. Função liberar-versao + segredo GITHUB_TOKEN_LIBERAR.

## 5.11
- Excluir usuário: em Ajustes › Usuários (administrador do cliente) e no Sistema mãe › Usuários. Apaga só o acesso; tudo o que a pessoa lançou continua. Ninguém exclui a si mesmo nem o suporte (schema 6).

## 5.10
- Ajustes do cliente mostram só o que ele ajusta: sem Conexão (URL e chave), sem painéis de módulos desligados na licença, importação de backup só para administrador, sem instruções de Supabase.
- Suporte fixo (schema 5): o e-mail do suporte é sempre administrador; ninguém do cliente consegue tirá-lo, bloqueá-lo ou trocar a senha dele, e a configuração não pode ser apagada. Aparece como "SUPORTE · fixo" na lista de usuários.
- Fotos de pessoas enquadradas pelo rosto (parte de cima da foto), não pelo centro.

## 5.9 — 01/01/2027
- GPS pelo CSV do K-Sport/Catapult: cada atividade separada, total da sessão, aquecimento de jogo fora do total, vários arquivos no mesmo dia somam.
- Aba GPS nova: Dia (cartões de leitura rápida, tabela com as métricas escolhidas, médias por grupo, % do mesmo MD, % da média de jogo e % do jogo anterior), Atividades (liga cada atividade à tarefa da sessão), Semana (índice relativo ao jogo por dia), Por MD (padrão de cada dia do microciclo por atleta) e Aguda:crônica.
- Escolha de métricas e cartões (Métricas) para todo o sistema.
- PSE pelo PDF do clube (imagem): leitura pela cor e pelo desenho dos números, com conferência antes de salvar.
- PSE e bem-estar no formato do relatório do clube: média do grupo, distribuição, cartões por atleta, análise longitudinal e matriz por dia.
- Questionário do atleta novo: foto e busca, rostos de 1 a 7, barra de progresso, dor marcada tocando no corpo (frente e costas) com intensidade por local, tela de confirmação; 4 idiomas.
- Aviso de dor no mesmo local em vários dias (Início e Bem-estar); regra em Ajustes › Performance.
- Sessões em cartões por semana; cada tarefa da sessão com os próprios arquivos (foto, vídeo, PDF, planilha) e o GPS da atividade.
- Relatórios: marcar campos não volta mais a tela para o topo.
- Sistema mãe: painel de clientes (teste, bloqueio, módulos, marca de cada um, config.js pronto), módulos em evolução, tela de acesso suspenso, exemplos de tudo em ?demo=1.
- Ajustes › Usuários: bloquear e liberar quem entra.
- Sistema mãe › Usuários de cada cliente: adicionar pessoa, bloquear, liberar, definir senha e tornar adm sem abrir o Supabase do cliente (função usuarios-clientes; a Secret key de cada cliente fica só nos segredos do sistema mãe).
- Grupos e siglas (Ajustes): RTP, DM, goleiros ou grupos manuais; filtram o GPS, aparecem na presença da sessão e podem ficar fora da média do elenco. Quem está no DM, na transição ou no RTP sai do G1–G4 (Início, presença e GPS) e aparece na linha da própria sigla.
- Relatórios: a coluna de opções não volta mais para o topo ao marcar um campo.
- Bem-estar: cores e situação seguem Ajustes › Performance, inclusive a nota de sono, estresse e cansaço (atenção e alerta).
- Biblioteca do Supabase atualizada (aceita a chave nova sb_publishable_…); manter-ativo envia só a chave.
- schema.sql versão 4: questionário com foto e dor por local, bloqueio de usuário, consulta de licença.

## 5.8 — 01/01/2027
- config.js: a configuração de cada site (Supabase, nome, escudo e cor do clube) fica fora do index.html; a atualização do sistema mãe nunca mexe nela.
- Tela de login nova com nome, escudo e cor do clube, mostrar senha e e-mail lembrado.
- Ajustes › Minha conta (trocar a própria senha) e Usuários (administrador lista quem tem acesso e define senha para quem esqueceu, sem depender de e-mail).
- Lixeira: nada apagado se perde; restauração em Ajustes.
- Aviso de banco desatualizado em Ajustes (schema.sql versão 3).
- Modelos cliente/atualizar-do-sistema-mae.yml (versão aprovada, ramo estavel) e cliente/backup-diario.yml (backup diário num repositório privado).
- LEIA-ME: seções 8 (login e senhas), 9 (sistema mãe) e 10 (dados nunca se perdem).

## 5.7 — 01/01/2027
- Tela inicial: quadro "Atenção" com os atletas em amarelo (atenção) ou vermelho (alerta) por bem-estar, PSE e GPS, e os treinos fora do padrão.
- Menu "PSE e carga": indicadores do dia, alertas, tabela com carga semanal, aguda:crônica e monotonia, gráficos de carga semanal, PSE por MD e carga por atleta.
- Treino fora do padrão: média do elenco (distância total, intensa, PSE e carga) comparada com os últimos treinos do mesmo MD; aparece na tela inicial, na Performance e na ficha da sessão.
- Ajustes › Performance: regras de alerta editáveis (bem-estar, dor, aguda:crônica, monotonia, PSE, GPS, % do padrão, dias na tela inicial).
- Questionário por link em português, espanhol, inglês e francês (as respostas são salvas em português).
- LEIA-ME: passo a passo do questionário por link.

## 5.6 — 01/01/2027
- Jogos › Cartões e suspensões: por competição, amarelos no ciclo (zerados nas datas de Ajustes), total, vermelhos, situação para o próximo jogo (suspenso com motivo e jogos restantes, pendurado, liberado) e histórico.
- Suspensão por julgamento (STJD/TJD): pena total em jogos a partir da data do julgamento, descontando sozinho o jogo automático do vermelho; vale para uma competição ou todas; editar e excluir.
- Correção: vermelho direto depois de um amarelo no mesmo jogo agora conta o amarelo no acúmulo (o 2º amarelo continua sem contar).

## 5.5 — 01/01/2027
- Mapa do corpo: imagem anatômica frente e costas (corpo.jpg) como padrão para todos que abrirem o sistema; ainda dá para trocar em Ajustes.
- Questionário por link igual ao do clube: sono, estresse e cansaço de 1 a 7 (com a descrição do sono), dor de 0 a 7 e local da dor por região com lado direito, esquerdo ou ambos.

## 5.4 — 01/01/2027
- Performance (menu Equipe): bem-estar, PSE e carga interna, GPS, importação de relatórios e questionário por link.
- Importar relatórios: lê o PDF de bem-estar pré-treino e o relatório diário de GPS do clube (vários de uma vez), pega o dia e salva em cada atleta; nomes não reconhecidos são associados uma vez e o sistema lembra.
- Bem-estar: situação do dia com alertas pela média do próprio atleta (28 dias) e pela dor; gráficos do elenco e do atleta.
- PSE (CR-10 de Foster): carga interna = PSE × minutos do atleta; acumulado semanal, aguda:crônica e monotonia; lançamento à mão.
- GPS: tabela do dia com média, acumulado semanal de distância total e aguda:crônica de distância total, intensa e sprint.
- Questionário por link (com Supabase): o atleta escolhe o nome e responde bem-estar ou PSE no celular; a resposta cai no dia e no atleta. schema.sql ganhou as funções do link e libera todos os tipos de registro.
- Mapa do corpo: desenho anatômico frente e costas (licença MIT) para todos, maior, sem botão de vista; clique lista os atletas lesionados da região.
- Ajustes: Departamento médico em largura total; grupos alinhados.

## 5.3 — 31/12/2026
- Estudo epidemiológico: mapa do corpo trazido do projeto Minutagem (desenho ou imagem anatômica frente e costas, medida por entradas ou dias perdidos, clique na região filtra o gráfico e lista as lesões) e gráfico "O que mais acontece" por gravidade (Fuller et al., 2006).
- Ajustes › Departamento médico: escolher a imagem do corpo (detecta frente e costas sozinho).
- Linha do tempo das lesões: meses no topo (o cabeçalho estava preso na coluna dos nomes), faixas alternadas por mês e marca de hoje.
- Mapa de disponibilidade: o período inteiro numa tela só, sem rolar para o lado.

## 5.2 — 31/12/2026
- Assistências: quando a súmula não traz, o jogo herda a assistência da ESPN (mesmo autor e minuto); a sincronização completa as assistências que faltam em jogos com súmula.
- Súmula salva no jogo: texto sempre; PDF no Supabase (online) ou neste navegador (modo local). Botão "Ver súmula" na ficha do jogo.
- Calendário: legenda acima do mês e do ano; nome do adversário e do campeonato inteiros.
- Disponibilidade: mapa sempre dia a dia (rola para o lado em períodos longos), nome e % fixos; rótulos dos indicadores mais curtos.
- Minutagem: abre do que está salvo e só busca de novo quando houve jogo desde o último salvamento (ou após 3 dias), sem perder os filtros.
- Departamento médico: quadros DM e Retorno lado a lado, disponíveis por posição; campos e fases só em Ajustes, num editor de listas (subir, descer, apagar, acrescentar).
- Relatórios: indicadores do mesmo tamanho com rótulos curtos; comissão numa linha, sem repetir o treinador.
- Microciclo: jogos e sessões do dia na ordem do horário.

## 5.1 — 31/12/2026
- Tema claro por padrão (Ajustes › Aparência: claro, escuro ou igual ao aparelho).
- Grupos pelo último jogo em linhas, com rótulo G1–G4 em destaque independente da cor do clube; suspenso para o próximo jogo em vermelho (SUSPENSO) e pendurado em amarelo.
- Fases da lesão configuráveis (padrão DM, FISIO, RTP): mudança de fase com data no registro da lesão, botões "Passar para … hoje"; TRANS virou RTP em todo o sistema.
- Departamento médico: aba "Campos e fases" e painel em Ajustes para acrescentar, retirar e reordenar fases, tipos, regiões, mecanismos, contextos e lados.
- Calendário: jogo num cartão único (competição, mando, nome completo, escudos e placar na ordem mandante × visitante com V/E/D); ano com lista de jogos em cada mês.
- Placar sempre mandante × visitante, com o resultado escrito, nas dicas e fichas.
- Jogos: V, E e D do mesmo tamanho.
- Súmula: janela própria para arrastar o PDF (ou colar o texto), com resumo do que foi lido e do que muda em relação à ESPN antes de salvar.
- Atletas do jogo organizados por situação (titulares, entraram, banco, não relacionados) ou por posição; aviso de origem ESPN ou súmula.
- Cartões da ESPN também lidos do resumo da partida quando os lances não trazem.
- Disponibilidade em abas (situação do dia, mapa, mês a mês e semana a semana, por atleta); mapa em grade dia a dia (ou semana a semana em períodos longos) com ordenação.
- Atleta da base: "+ Atleta da base" na presença da sessão; fica fora do elenco e da conta de disponibilidade.
- Minutagem abre do que já foi salvo (cache no navegador) e só atualiza sozinha depois de 6 horas.

## 5.0 — 31/12/2026
- Início: a semana agora é o próprio quadro do microciclo, editável na tela (MD e atividades); fichas dos resultados ao passar o mouse; grupos do último jogo (G1 titulares, G2 entraram, G3 banco, G4 não relacionados) com foto, suspensos e pendurados para o próximo jogo.
- Sessão: presença por posição e número da camisa, botões por grupo do último jogo, motivos de ausência configuráveis em Ajustes, DM e transição preenchidos automaticamente a partir do Departamento médico, observação por atleta.
- Calendário: competição acima do jogo, 🏠 casa / ✈️ fora, ficha do jogo e ficha da sessão ao clicar; anual com empate mais visível.
- Jogos: filtro de período e competição com vitórias, empates, derrotas, gols e aproveitamento.
- Súmula como padrão ouro: jogo lançado pela súmula não é sobrescrito pela ESPN; botão de súmula em cada jogo.
- Disponibilidade com definição científica (Hägglund et al., 2013): mapa por atleta, mês a mês, semana a semana e tabela por atleta.
- Departamento médico: estudo epidemiológico trazido do projeto Minutagem (incidência por 1.000 h com exposição real, carga de lesão, literatura, linha do tempo, matriz de risco, gravidade, mecanismo, diagnósticos, atletas, exclusão de lesões, CSV e PDF).
- Cartões: regra por competição (amarelos que suspendem, datas para zerar, "Zerar hoje"); jogos de suspensão editáveis no vermelho.
- Relatórios: indicadores em uma linha e menu lateral com rolagem própria. Minutagem já abre com o período da temporada.

## 4.9 — 31/12/2026
- **Leitor de súmula refeito** e testado com súmulas reais da CBF (Série A) e da FPF (Paranaense). Lê o PDF direto, inclusive o da FPF, que vem com a fonte codificada. Reconhece titulares, reservas, substituições com minuto (inclusive no intervalo), gols, gol contra, gols sofridos, amarelos, vermelhos (direto ou por 2º amarelo, também pós-jogo) e acréscimos. Usa nome, apelido e número da camisa e separa o seu time do adversário.
- **Cartões e suspensões**: bloco de cartões no jogo e alerta de quem fica suspenso ou pendurado no próximo jogo da competição (regra em Ajustes, padrão 3 amarelos). A ESPN traz os cartões na sincronização.
- **Goleiros**: gols sofridos por jogo, média e jogos sem sofrer gol. Gols por jogo para os demais.
- **Página do atleta reorganizada**: números em "Em jogo" e "Treino e saúde", tabela de jogos larga com resultado, gols, cartões e minutos, card do próximo jogo com a situação (disponível, suspenso, pendurado, DM).
- **Disponibilidade** (novo menu): disponíveis por posição, DM, transição, suspensos, pendurados e ausentes para o dia ou o próximo jogo; evolução semanal e dias fora por atleta.
- **Comparar atletas** de qualquer time e competição no mesmo período: tabela com o melhor destacado, minutos acumulados e faixa jogo a jogo.
- **Calendário**: jogos com escudo, placar colorido por resultado e competição; lista e resumo dos jogos do mês; ano colorido por V/E/D; botão "Relatório do mês/ano".
- **Períodos**: seletor único (trabalho, ano, 90/30 dias, este mês ou qualquer mês) na Minutagem, no relatório, na página do atleta e na disponibilidade. O filtro de mês das Sessões virou lista (o Safari não tem campo de mês: era o quadrado vazio).
- Fotos e vídeos no trabalho; contador de mídias nas tarefas.
- Português: "Copa do Brazil", "TBD" e outros nomes da ESPN traduzidos.

## 4.8 — 30/12/2026
- **Calendário** (novo menu): mês inteiro com sessões, jogos, MD e barra de categorias por dia, ou o ano inteiro em 12 meses. Clique num dia vazio para criar sessão.
- **Minutagem do jogo reorganizada**: atletas por posição, com foto e número, botões Fora / Banco / Titular / Entrou e campo de minutos. Titular recebe a duração do jogo automaticamente; ao mudar a duração, os titulares acompanham. Busca por nome.
- **Ler súmula**: cole o texto ou envie o PDF da súmula (federação, CBF, ge). O sistema reconhece pelo nome os atletas do elenco, titulares, reservas, substituições com minuto, expulsões, acréscimos e gols.
- **Gols e assistências**: vêm automaticamente da ESPN na sincronização; nos outros jogos, "Colar relatório" reconhece minuto, autor, assistência e tipo (pênalti, falta, cabeça). Aparecem na página do atleta (gols · assistências, G/A por jogo, Excel), nas colunas G e A da minutagem e no gráfico de artilharia do relatório.
- MD personalizado no formato compacto (MD+3-4, MD-4+3) em uma linha.
- Ausência "Outro" com campo para escrever o motivo.
- Minutagem lembra time, período e filtros, e já carrega sozinha ao abrir.

## 4.7 — 30/12/2026
- Relatório: resumo em uma linha só, comissão técnica discreta no topo, cada seção presa ao primeiro quadro (sem título solto no fim da página), campo de **Observações** que entra no relatório, botões **Este mês / Mês anterior** e seletor de mês, distribuição por categoria com % e minutos.
- MD personalizado (ex.: MD+3/MD-4) no quadro do microciclo; dias sem sessão aparecem como "sem sessão" (Folga só quando marcada).
- Escudos sempre em placa branca, visíveis no tema escuro.
- Periodização mostra os jogos dentro de cada microciclo e cria a temporada inteira a partir dos jogos do sistema.
- Jogos: **Colar tabela (estadual)** para lançar de uma vez o calendário de competições que a ESPN não cobre, com busca de escudos.
- Página do atleta: treino por categoria com total e % de cada categoria.
- Nomes antigos de competições em inglês convertidos para português.

## 4.6 — 30/12/2026
- **MD de cada dia editável** no quadro do microciclo: toque no MD e escolha (MD-6 a MD+3 ou Folga) ou volte ao automático. A escolha vale para o dia todo, atualiza as sessões daquele dia e já vem preenchida ao criar sessão nova.
- **Relatório redesenhado**: cabeçalho com escudo, período e treinador; seções numeradas (Treino, Jogos, Departamento médico, Comissão técnica); seções sem dados mostram um aviso curto no lugar de gráfico vazio; participação só com quem treinou.
- **Fotos da comissão técnica** (treinador e cada membro) no cadastro do trabalho e no final do relatório.
- **Fotos dos atletas nas tabelas** (minutagem, súmula do jogo, importação, tabelas do relatório). Atleta importado usa a foto da ESPN quando existe.
- Súmula do jogo: sem a coluna "base 90′", posição e número vindos do cadastro do sistema, clique no atleta abre a página dele.
- Janelas (modais) rolam por dentro: corrigido o conteúdo vazando por cima do cabeçalho no Safari.
- Campos de data do relatório não cortam mais.
- Fonte identificada como **ESPN**; nomes das competições em português (Brasileirão Série A, Libertadores, Paulistão…).

## 4.5 — 30/12/2026
- **Página do atleta**: abre ao clicar no atleta (Elenco ou Minutagem). Mostra jogos, titularidades, minutos em jogo e % do possível, minutos por competição, presença e minutos de treino, carga semanal (treino + jogo), treino por categoria, lesões com dias fora e gravidade, disponibilidade, ausências, vídeos. Filtro de período, Excel e PDF.
- **Minutagem por competição**: barras empilhadas com uma cor por competição (a principal em azul), cores também nos filtros, na tabela, na sequência dos últimos jogos e na lista de jogos. Número da camisa em destaque e nome de uso do cadastro.
- **Importar elenco** agora funciona direto no Elenco: escolhe a data, lista quem jogou com jogos e minutos e deixa desmarcar quem não fica.
- **Quadro do microciclo**: visual da semana com dia em relação ao jogo (MD-3, MD, MD+1), sessões com tarefas e minutos coloridos por categoria, jogo com escudos, folgas e distribuição do tempo. Impressão em A4 paisagem.
- Ajustes: cada lista explica para que serve.
- Removida a fonte paga (API-Football). Fica só a base aberta, gratuita, mais a súmula rápida.

## 4.4 — 30/12/2026
- **Súmula rápida** em cada jogo: marque titulares e banco, lance substituições e expulsões (minuto + acréscimo) e os acréscimos de cada tempo; o sistema calcula os minutos de todos com acréscimos. Serve para competições que a base aberta não traz (ex.: Paranaense) e para corrigir qualquer jogo.

## 4.3 — 30/12/2026
- "Testar chave" da API-Football agora lista os campeonatos estaduais cobertos e indica quais têm escalação e eventos (os que dão para minutar). Jogos dos estaduais entram junto na sincronização, como as demais competições do time.

## 4.2 — 30/12/2026
- **API-Football** como fonte de jogos e minutagem (chave em Ajustes, botão "Testar chave" com plano e consultas do dia). Súmulas lidas em lotes de 20 e guardadas, para gastar poucas consultas. A base aberta gratuita continua como alternativa.
- **Rótulos de dados** nos gráficos (valor na ponta das barras, total no topo das colunas empilhadas e valor de cada faixa quando cabe) e **botão "Tabela"** em todo gráfico. No relatório: opções "Rótulos de dados" e "Tabela abaixo de cada gráfico", que também saem no PDF.
- Função de apoio do Supabase renomeada para `dados`.

## 4.0 — 30/12/2026
- **Ficha completa do atleta**: nascimento (idade automática), nacionalidade, naturalidade, posição secundária, pé, altura, peso, chegada, contrato, clube anterior, contato; **vídeos do YouTube** (lances, highlights) com player dentro do sistema; resumo de sessões, minutos, jogos e lesões.
- **Departamento médico**: registro de lesões (tipo, região, lado, mecanismo, contexto, recidiva, previsão), quadro do dia (DM / transição / disponíveis), análise com disponibilidade semanal, região, gravidade, mecanismo e dias perdidos. Atletas no DM entram como ausentes nas sessões novas.
- **Minutagem com acréscimos** (duração real de cada tempo pela súmula; estimada quando a súmula não marca o fim) e **sem atletas repetidos** (IDs duplicados da fonte são unidos pelo nome). Elenco ganhou "Revisar e unir" para repetidos já cadastrados.
- **Jogos sincronizados**: calendário de todas as competições (realizados e próximos), escudos, placares e minutagem; placar no formato mandante × visitante, sem "@"; escudo do adversário em jogos manuais.
- **Página de cada ciclo** (macro, meso, micro) com gráficos, semana, plano detalhado das sessões, jogos; exporta PDF e Excel.
- **Relatórios montáveis**: escolha período, seções e atletas; gráficos no lugar das tabelas (tabelas detalhadas opcionais); PDF neutro e Excel com várias abas.
- **Início com gráficos**: carga semanal por categoria, jogos, departamento médico.
- Identidade: barra lateral na cor do clube em tom escuro, escudo sobre base branca; paleta de categorias validada para daltonismo.

## 3.0 — 30/12/2026
- **Trabalhos**: time, treinador, comissão técnica e modelo de jogo agrupados por período. Ao trocar de time ou de treinador, "Iniciar novo trabalho" arquiva o anterior (sessões, jogos, elenco, relatórios) e permite levar modelo de jogo, banco de tarefas e elenco.
- **Modelo de jogo** com editor próprio: momentos › princípios › subprincípios em colunas, cada item com descrição, comportamentos-chave e observações do treinador; renomear atualiza as tarefas; versão em documento para imprimir/PDF; edição como texto para colar do Word.
- **Elenco**: "Adicionar atleta" em sequência (Enter salva e abre o próximo), posição em botões, foto pela câmera, atalho "+ posição" em cada grupo; busca; tela inicial com três caminhos (um por um, colar lista, importação automática).
- Menu reorganizado em grupos; no celular, 4 atalhos + "Mais".
- Treinador e período aparecem na barra lateral; tocar no escudo abre o trabalho.
- Dados da versão 2 migram sozinhos para o primeiro trabalho.

## 2.0 — 08/12/2026
- Identidade do clube (escudo e cor do clube), novo visual, formulários em grade.
- Minutagem automática: qualquer time, todas as competições, a partir de uma data.
- Modelo de jogo em texto, linha do tempo da temporada.

## 1.0 — 08/12/2026
- Primeira versão: sessões, tarefas, atletas, jogos, periodização, relatórios, Supabase.
