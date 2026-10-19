FAROL 7 - RESGATE EM ÓRBITA

1 IDENTIFICAÇÃO

Nome: Cauan Augusto

Matrícula: RA 924963

Turma: 9906.1.01-6

Disciplina: Introdução a Algoritmos

Título do jogo: FAROL 7 - RESGATE EM ÓRBITA

Etapa entregue: Etapa 3


2 COMO EXECUTAR

Primeiro é necessário ter o Python 3 instalado no computador.

Depois, basta descompactar o arquivo ZIP da entrega e abrir a pasta do projeto.

Para executar pelo Visual Studio Code, abra o arquivo Main.py e clique em Run Python File, no canto superior direito.

Também é possível executar pelo terminal. Para isso, abra o terminal na pasta do projeto e digite:

`python Main.py`

Os arquivos Main.py, Tripulantes.py, Inventario.py e Relatorio.py precisam estar na mesma pasta.


3 OBJETIVO DESTA ETAPA

Nesta etapa foram adicionadas novas funcionalidades ao jogo, principalmente o sistema de tripulantes, resgate e inventário.

Também foram utilizadas funções para organizar melhor o código, trabalhando com parâmetros, retornos e listas.

Os sistemas das etapas anteriores, como os recursos da estação, eventos automáticos, turnos e diagnóstico, continuam funcionando.


4 MENUS

Menu Principal

1 Nova Partida: inicia uma nova missão.

2 Continuar Partida: permite continuar uma partida que foi pausada.

3 Ver Instruções: mostra as informações básicas do jogo.

0 Encerrar Programa: fecha o programa.


Menu de Ações

1 Ver Status: mostra os recursos e as informações da partida.

2 Explorar Corredor: permite explorar um dos corredores da estação.

3 Reparar: recupera integridade utilizando energia.

4 Descansar: recupera energia.

5 Ver Objetivos: mostra os objetivos da missão.

6 Executar Diagnóstico: verifica a situação dos módulos.

7 Tripulantes: abre o menu de gerenciamento da equipe.

8 Inventário: abre o menu de itens.

9 Relatório: mostra um resumo da partida.

0 Voltar para o Menu Principal: retorna ao menu inicial.


Menu Tripulantes

1 Listar Equipe: mostra os quatro tripulantes e seus estados.

2 Buscar por Nome: procura um tripulante pelo nome.

3 Resgatar por Número: permite resgatar um tripulante.

0 Voltar: retorna ao menu de ações.


Menu Inventário

1 Listar: mostra os itens coletados e a ocupação do inventário.

2 Coletar Item: permite adicionar um item ao inventário.

0 Voltar: retorna ao menu de ações.


5 REGRAS DOS RECURSOS

Os recursos iniciais da estação são 100 de oxigênio, 100 de integridade e 30 de energia.

A ação Explorar Corredor reduz 5 de oxigênio e 2 de integridade.

A ação Reparar utiliza 5 de energia para recuperar até 10 de integridade.

A ação Descansar recupera até 5 de energia.

O oxigênio e a integridade possuem limite máximo de 100, enquanto a energia possui limite máximo de 30, nenhum recurso pode ficar abaixo de zero.

As ações realizadas com sucesso consomem um turno. Consultar informações, cancelar ações ou tentar realizar uma ação inválida não consome turno.


6 EVENTOS AUTOMÁTICOS

Os eventos continuam acontecendo depois das ações que consomem turno.

O Vazamento acontece nos turnos múltiplos de 4 e reduz 10 de oxigênio.

O Curto-circuito acontece nos turnos múltiplos de 5 e reduz 8 de energia.

O Suprimento acontece nos turnos múltiplos de 3, desde que não sejam também múltiplos de 4 ou 5, e recupera 6 de oxigênio.

Primeiro são aplicadas as alterações da ação escolhida, depois os eventos e, por último, os limites dos recursos.


7 SISTEMA DE TRIPULANTES E RESGATE

Nesta etapa foram adicionados quatro tripulantes

Os nomes e os estados dos tripulantes são armazenados em duas listas. Cada posição da lista de nomes corresponde à mesma posição da lista de estados.

O jogador pode listar os tripulantes, buscar pelo nome e resgatar utilizando o número correspondente.

Quando um tripulante é resgatado, seu estado muda para resgatado.

Cada tripulante só pode ser resgatado uma vez. Caso o jogador tente resgatar alguém que já foi resgatado, a ação é recusada.

Os resgates realizados com sucesso consomem um turno. A quantidade de tripulantes resgatados é calculada pela lista de estados.


8 SISTEMA DE INVENTÁRIO

O inventário foi criado utilizando uma lista de strings e possui capacidade máxima de cinco itens.

O jogador pode listar os itens armazenados e coletar novos itens.

É permitido coletar itens com nomes repetidos, mas cada item ocupa uma vaga diferente.

Quando o inventário está cheio, não é possível coletar mais itens.

Uma coleta realizada com sucesso consome um turno. Consultar o inventário ou cancelar uma coleta não consome turno.

Nesta etapa ainda não é possível utilizar, descartar ou consumir os itens coletados.


9 DIAGNÓSTICO

O diagnóstico verifica três módulos da estação: Energia, Comunicações e Suporte de Vida.

O módulo Energia utiliza o valor da energia disponível.

O módulo Comunicações utiliza o valor da integridade.

O módulo Suporte de Vida utiliza o valor do oxigênio.

Cada módulo recebe a classificação ESTÁVEL ou ATENÇÃO, dependendo do valor do recurso.

No final, o programa também mostra quantos módulos estão em atenção.

Executar o diagnóstico não altera os recursos e não consome turno.


10 RELATÓRIO DA PARTIDA

Nesta etapa também foi adicionada uma opção para gerar um relatório da partida.

O relatório mostra os valores atuais de oxigênio, integridade e energia, a quantidade de tripulantes resgatados, a ocupação do inventário, o próximo turno e quantos turnos já foram realizados.

As informações são organizadas por uma função que retorna uma lista de mensagens, que depois são mostradas na tela.

Consultar o relatório não consome turno e não altera os dados da partida.


11 PAUSA, NOVA PARTIDA E DERROTA

O jogador pode voltar ao menu principal sem perder o progresso da partida.

Ao escolher Continuar Partida, os recursos, turnos, tripulantes resgatados e itens coletados são mantidos.

Ao escolher Nova Partida, os recursos voltam aos valores iniciais, os turnos são reiniciados e as listas de tripulantes e inventário são recriadas.

A partida termina em derrota quando o oxigênio chega a zero, a integridade chega a zero ou o turno 20 é concluído.

Caso mais de uma condição de derrota aconteça ao mesmo tempo, o programa verifica primeiro o oxigênio, depois a integridade e, por último, o limite de turnos.

Depois que a partida termina, não é possível continuar aquela missão.


12 TESTES E FALHAS CONHECIDAS

Foram realizados 13 grupos de testes, incluindo menus, tripulantes, inventário, diagnóstico, eventos e condições de derrota. Os resultados estão registrados em processo/E3_testes.txt.

Falhas encontradas e corrigidas: A busca inicialmente não reconhecia nomes com letras minúsculas, como "julia". O inventário também aceitava nomes formados apenas por espaços, ocupando uma vaga e consumindo turno. Ambas as falhas foram corrigidas e passaram nos retestes.

Falhas conhecidas: Não foram identificadas outras falhas nos testes realizados. Ainda podem existir situações não testadas.


13 USO DE INTELIGÊNCIA ARTIFICIAL

Ferramenta: ChatGPT (OpenAI), modelo GPT-6.

Período de utilização: Outubro de 2026.

Objetivo: Utilizei a ferramenta como apoio para esclarecer dúvidas sobre Python, compreender o funcionamento de funções, listas, parâmetros e retornos, além de revisar a lógica do programa, sugerir testes e auxiliar na organização da documentação.

Prompts relevantes: Fiz perguntas sobre como validar opções, modificar elementos de listas, utilizar return, organizar funções de tripulantes e inventário e verificar o funcionamento dos turnos. Também solicitei ajuda para revisar os casos de teste e estruturar os registros da Etapa 3.

Trechos aproveitados: Aproveitei explicações sobre validação de entradas, manipulação de listas e retorno de funções, além de sugestões para os testes e textos de apoio à documentação, incluindo a tabela de funções e o histórico de versões.

Alterações realizadas: Ajustei o código durante o desenvolvimento, organizei as funções em arquivos separados e revisei as validações e o funcionamento das ações. A documentação foi organizada com auxílio da ferramenta e deve ser conferida de acordo com o desenvolvimento realizado.

Testes executados: Realizei 13 grupos de testes, incluindo validação de menus, resgate de tripulantes, coleta de itens, diagnóstico, eventos por turno e condições de derrota. Os resultados estão registrados em processo/E3_testes.txt.

Exemplos de prompts e códigos utilizados com apoio de IA

Prompt 1: "Como substituir um elemento de uma lista dentro de uma função?"

Trecho trabalhado:

estados[i] = "resgatado"

Utilizei a explicação para compreender como atualizar o estado de um tripulante na lista.

Prompt 2: "Como adicionar um item ao inventário?"

Trecho trabalhado:

inventario.append(item)

Utilizei a explicação para implementar a coleta de itens, respeitando o limite de cinco vagas.

Prompt 3: "Para que serve o return em uma função?"

Trecho trabalhado:

return sucesso, mensagem

Estudei como retornar resultados de uma função e utilizar esses valores no programa principal.

Prompt 4: "Como testar as funções individualmente?"

Utilizei sugestões de casos de teste para verificar entradas válidas, inválidas e situações de limite. Executei os testes e registrei os resultados no arquivo processo/E3_testes.txt.

Prompt 5: "Como organizar o histórico de versões da Etapa 3?"

Utilizei o ChatGPT para auxiliar na redação e organização dos arquivos E3_historico.txt e E3_tabela_funcoes.txt, com base no código e nos testes do projeto.

Revisões e verificações: Durante o desenvolvimento, revisei as validações, os retornos das funções e os resultados dos testes. As alterações e os testes estão documentados nos arquivos da pasta processo.