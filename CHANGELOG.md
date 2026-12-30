# Histórico de versões

## 4.0 — 30/12/2026
- **Ficha completa do atleta**: nascimento (idade automática), nacionalidade, naturalidade, posição secundária, pé, altura, peso, chegada, contrato, clube anterior, contato; **vídeos do YouTube** (lances, highlights) com player dentro do sistema; resumo de sessões, minutos, jogos e lesões.
- **Departamento médico**: registro de lesões (tipo, região, lado, mecanismo, contexto, recidiva, previsão), quadro do dia (DM / transição / disponíveis), análise com disponibilidade semanal, região, gravidade, mecanismo e dias perdidos. Atletas no DM entram como ausentes nas sessões novas.
- **Minutagem com acréscimos** (duração real de cada tempo pela súmula do ESPN; estimada quando a súmula não marca o fim) e **sem atletas repetidos** (IDs duplicados do ESPN são unidos pelo nome). Elenco ganhou "Revisar e unir" para repetidos já cadastrados.
- **Jogos sincronizados com o ESPN**: calendário de todas as competições (realizados e próximos), escudos, placares e minutagem; placar no formato mandante × visitante, sem "@"; escudo do adversário em jogos manuais.
- **Página de cada ciclo** (macro, meso, micro) com gráficos, semana, plano detalhado das sessões, jogos; exporta PDF e Excel.
- **Relatórios montáveis**: escolha período, seções e atletas; gráficos no lugar das tabelas (tabelas detalhadas opcionais); PDF neutro e Excel com várias abas.
- **Início com gráficos**: carga semanal por categoria, jogos, departamento médico.
- Identidade: barra lateral na cor do clube em tom escuro, escudo sobre base branca; paleta de categorias validada para daltonismo.

## 3.0 — 30/12/2026
- **Trabalhos**: time, treinador, comissão técnica e modelo de jogo agrupados por período. Ao trocar de time ou de treinador, "Iniciar novo trabalho" arquiva o anterior (sessões, jogos, elenco, relatórios) e permite levar modelo de jogo, banco de tarefas e elenco.
- **Modelo de jogo** com editor próprio: momentos › princípios › subprincípios em colunas, cada item com descrição, comportamentos-chave e observações do treinador; renomear atualiza as tarefas; versão em documento para imprimir/PDF; edição como texto para colar do Word.
- **Elenco**: "Adicionar atleta" em sequência (Enter salva e abre o próximo), posição em botões, foto pela câmera, atalho "+ posição" em cada grupo; busca; tela inicial com três caminhos (um por um, colar lista, ESPN).
- Menu reorganizado em grupos; no celular, 4 atalhos + "Mais".
- Treinador e período aparecem na barra lateral; tocar no escudo abre o trabalho.
- Dados da versão 2 migram sozinhos para o primeiro trabalho.

## 2.0 — 08/12/2026
- Identidade do clube (escudo e cor via ESPN), novo visual, formulários em grade.
- Minutagem pelo ESPN: qualquer time, todas as competições, a partir de uma data.
- Modelo de jogo em texto, linha do tempo da temporada.

## 1.0 — 08/12/2026
- Primeira versão: sessões, tarefas, atletas, jogos, periodização, relatórios, Supabase.
