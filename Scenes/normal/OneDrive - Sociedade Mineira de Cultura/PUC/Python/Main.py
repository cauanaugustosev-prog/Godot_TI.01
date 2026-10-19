# -*- coding: utf-8 -*-
#FAROL 7 — RESGATE EM ÓRBITA
#Narrativa: Tempestade solar atingiu a estação científica Farol 7, e a equipe de resgate IARA foi enviada.

#Vitória: até o final do turno 20, manter oxigênio e integridade acima de zero, religar os 3 módulos (Energia, Comunicações e Suporte de Vida), resgatar os 4 tripulantes e chegar à Doca

#Derrota: A missão termina em derrota se oxigênio chegar a 0, integridade chegar a 0 ou o turno 20 terminar sem que todos os objetivos de vitória tenham sido cumpridos.
from Tripulantes import *
from Inventario import *
from Relatorio import *
#variáveis:
programa_aberto = True
partida_criada = False
partida_ativa = False
partida_encerrada = False
turno = 1
oxigenio = 100
integridade = 100
energia = 30
quantidade = 0
modulos_religados = 0 
turnos_realizados = 0
local_atual = "Doca"
nomes = ["Cesar", "Beronaldo", "Julia", "Bela"]
estados = ["Perdido", "Perdido", "Perdida", "Perdida"]
inventario = []


#Menu Principal:
def confirmar_acao():
    """Confirma se o jogador deseja realizar uma ação."""

    opcao = input("Você deseja prosseguir? S/N: ")

    while opcao != "S" and opcao != "s" and opcao != "N" and opcao != "n":
        print("Digite apenas S/N!")
        opcao = input("Você deseja prosseguir? S/N: ")

    if opcao == "S" or opcao == "s":
        return True

    return False
#Validar
def validar_opcao(opcao, opcoes):
    """Verifica se a opção digitada é válida."""
    for i in opcoes:
        if opcao == i:
            return True

    return False
#Menus:
def mostrar_menu(tipo):
    """Mostra o menu escolhido."""

    if tipo == "principal":
        print("Menu Principal")
        print("1. Nova Partida")
        print("2. Continuar Partida")
        print("3. Ver Instruções")
        print("0. Encerrar Programa")

    elif tipo == "acoes":
        print("Menu de Ações:")
        print("1. Ver status")
        print("2. Explorar corredor")
        print("3. Reparar")
        print("4. Descansar")
        print("5. Ver objetivos")
        print("6. Executar diagnóstico")
        print("7. Tripulantes")
        print("8. Inventário")
        print("9. Relatório")
        print("0. Voltar para o Menu principal")

while programa_aberto == True:

    mostrar_menu("principal")

    opcao = input("Escolha sua Opção: ")
    
    while validar_opcao(opcao, ["0", "1", "2", "3"]) == False:
        print("Opção inválida!")
        opcao = input("Escolha sua Opção: ")
    
#Nova Partida
    def nova_partida():
        """Cria uma partida com os valores iniciais."""
        partida_criada = True
        partida_ativa = True
        partida_encerrada = False
        turno = 1
        oxigenio = 100
        integridade = 100
        energia = 30
        quantidade = 0
        modulos_religados = 0
        turnos_realizados = 0
        local_atual = "Doca"
        nomes = ["Cesar", "Beronaldo", "Julia", "Bela"]
        estados = ["Perdido", "Perdido", "Perdida", "Perdida"]
        inventario = []

        return partida_criada, partida_ativa, partida_encerrada, turno, oxigenio, integridade, energia, quantidade, modulos_religados, turnos_realizados, local_atual, nomes, estados, inventario

#Continuar Partida
    def continuar_partida(partida_criada, partida_ativa, partida_encerrada):
        """Controla a continuação da partida."""

        opcao = input("Você deseja continuar a partida? S/N: ")

        while opcao != "S" and opcao != "s" and opcao != "N" and opcao != "n":
            print("Apenas digite S/N")
            opcao = input("Você deseja continuar a partida? S/N: ")

        if opcao == "S" or opcao == "s":
            if partida_criada == True and partida_encerrada == False:
                partida_ativa = True
                print("Partida Carregada")
        else:
            print("Não há partida criada, vá em Nova Partida")

        return partida_criada, partida_ativa

#Ver Instruções
    def ver_intrucoes(turno, oxigenio, integridade, energia, tripulantes_resgatados, modulos_religados):
        """Mostra as instruções do jogo."""
        print(f"Turno: {turno}")
        print(f"Oxigenio: {oxigenio}")
        print(f"Integridade {integridade}:")
        print(f"Energia: {energia}")
        print(f"Tripulantes Resgatados: {tripulantes_resgatados}")
        print(f"Módulos Religados: {modulos_religados}")
        print("Limites de turno: 20")
        print("Derrota: A missão termina em derrota se oxigênio chegar a 0, integridade chegar a 0 ou o turno 20 terminar sem que todos os objetivos de vitória tenham sido cumpridos.")

#Encerrar Programa
    def encerrar_programa(programa_aberto):
        """Controla o encerramento do programa."""
        opcao = input("Você deseja fechar o programa? S/N: ")
        while opcao != "S" and opcao != "s" and opcao != "N" and opcao != "n":
            print("Apenas digite S/N")
            opcao = input("Você deseja fechar o programa? S/N: ")
        if opcao == "S" or opcao == "s":
            print("Programa Encerrado")
            programa_aberto = False
        else:
            print("Programa continua aberto")

        return programa_aberto

    
    

#Chamar funções
    if opcao == "1":
        opcao = input("Você deseja criar uma Nova Partida S/N: ")

        while opcao != "S" and opcao != "s" and opcao != "N" and opcao != "n":
            print("Digite apenas S/N!")
            confirmaropcao = input("Você deseja criar uma Nova Partida S/N: ")

        if opcao == "S" or opcao == "s":
            agente = input("Nome do Agente: ")

            while agente == "":
                print("Nome Inválido!")
                agente = input("Nome do Agente: ")

            partida_criada, partida_ativa, partida_encerrada, turno, oxigenio, integridade, energia, quantidade, modulos_religados, turnos_realizados, local_atual, nomes, estados, inventario = nova_partida()

            print("Nova partida criada!")
        else:
            print("Criação de partida cancelada!")

    elif opcao == "2":
        partida_criada, partida_ativa = continuar_partida(partida_criada, partida_ativa, partida_encerrada)
    
    elif opcao == "3":
        ver_intrucoes(turno, oxigenio, integridade, energia, contar_resgatados(estados), modulos_religados)
   
    elif opcao == "0":
        programa_aberto = encerrar_programa(programa_aberto)  
        
            

#Menu:
    while partida_ativa == True:
        partida_criada = True
        turno_usado = 0

        print(f"Turno: {turno} | Oxigênio: {oxigenio} | Integridade: {integridade} | Energia: {energia}")

        mostrar_menu("acoes")

        opcao = input("Escolha sua Opção: ")

        while validar_opcao(opcao, ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]) == False:
            print("Opção inválida!")
            opcao = input("Escolha sua Opção: ")
#Opções do Menu:

#Ver status:
        def ver_status(turno, oxigenio, integridade, energia, modulos_religados, estados, local_atual, inventario):
            """Mostra os recursos e o progresso da partida."""    
            print(f"Turno: {turno}")
            print(f"Oxigênio: {oxigenio}")
            print(f"Integridade: {integridade}")
            print(f"Energia: {energia}")
            quantidade = contar_resgatados(estados)
            print(f"Tripulantes resgatados: {quantidade}/4")
            print(f"Módulos religados: {modulos_religados}/3")
            print(f"Local atual: {local_atual}")
            print(f"Ocupação do inventário: {len(inventario)}/5")   

#Explorar corredor
        def explorar_corredor(oxigenio, integridade):
            """Calcula os recursos gastos durante a exploração."""
            turno_usado = 0
            mensagem = ""

            if oxigenio >= 0 and integridade > 0:
                oxigenio -= 5
                integridade -= 2
                turno_usado = 1
                mensagem = "Corredor explorado! Oxigênio -5, Integridade -2."

                if oxigenio < 0:
                    oxigenio = 0

                if integridade < 0:
                    integridade = 0

            else:
                mensagem = "Não é possível explorar com recursos esgotados!"

            return oxigenio, integridade, turno_usado, mensagem

#Reparar
        def reparar(energia, integridade):
            """Calcula o reparo da integridade da estação."""
            turno_usado = 0
            mensagem = ""

            if energia < 5:
                mensagem = "Energia insuficiente, necessário 5."

            elif integridade < 100:
                energia -= 5
                integridade += 10
                turno_usado = 1
                mensagem = "Reparo realizado! Energia -5, Integridade +10."

                if integridade > 100:
                    integridade = 100

            else:
                mensagem = "Integridade já está no máximo!"

            return energia, integridade, turno_usado, mensagem
#Descansar
        def descansar(energia):
            """Calcula a recuperação de energia."""   
            turno_usado = 0
            mensagem = ""

            if energia < 30:
                energia += 5
                turno_usado = 1
                mensagem = "Descanso realizado! Energia +5."

                if energia > 30:
                    energia = 30

            else:
                mensagem = "Energia já está no máximo!"

            return energia, turno_usado, mensagem

#Ver Objetivos
        def ver_objetivos():
            """Mostra os objetivos da missão."""
            print("1. Resgatar os sobreviventes")
            print("2. Religar todos os módulos")
            print("3. Escapar com tudo para Vencer")
            print("4. Cuidado para não ficar sem oxigenio e integridade")

#Executar diagnóstico
        def executar_diagnostico(energia, integridade, oxigenio):
            """Verifica os módulos e retorna o diagnóstico."""

            contador_alertas = 0
            relatorio = []

            if energia >= 15:
                relatorio.append("Energia: ESTÁVEL")
            else:
                relatorio.append("Energia: ATENÇÃO")
                contador_alertas += 1

            if integridade >= 50:
                relatorio.append("Comunicações: ESTÁVEL")
            else:
                relatorio.append("Comunicações: ATENÇÃO")
                contador_alertas += 1

            if oxigenio >= 50:
                relatorio.append("Suporte de Vida: ESTÁVEL")
            else:
                relatorio.append("Suporte de Vida: ATENÇÃO")
                contador_alertas += 1

            print(f"Total de módulos em atenção: {contador_alertas}")
            if contador_alertas == 0:
                print("Os três módulos estão estáveis")
            else:
                print("Observe os recursos antes de realizar novas ações")

            return relatorio, contador_alertas


        
#Tripulantes
        def menu_tripulantes(nomes, estados):
            """Controla a consulta e o resgate dos tripulantes."""
            turno_usado = 0
            opcao = ""

            while opcao != "0":
                print("Menu Tripulantes")
                print("1. Listar Equipe")
                print("2. Buscar por Nome")
                print("3. Resgatar por Número")
                print("0. Voltar")

                opcao = input("Escolha sua opção: ")

                if opcao == "1":
                    listar_tripulantes(nomes, estados)

                elif opcao == "2":
                    nome = input("Digite o nome: ")
                    i = buscar_tripulante(nomes, nome)

                    if i == -1:
                        print("Tripulante não encontrado!")
                    else:
                        print(i + 1, nomes[i], estados[i])

                elif opcao == "3":
                    numero = input("Digite o número (0 para cancelar): ")

                    if numero == "0":
                        print("Resgate cancelado!")

                    elif numero == "1" or numero == "2" or numero == "3" or numero == "4":
                        i = int(numero) - 1

                        sucesso, mensagem = resgatar_tripulante(estados, i)
                        print(mensagem)

                        if sucesso == True:
                            turno_usado = 1
                            opcao = "0"

                    else:
                        print("Número inválido!")

                elif opcao != "0":
                    print("Opção inválida!")

            return turno_usado
#Inventario
        def inventario_func(inventario):
            """Controla a consulta e a coleta de itens."""
            turno_usado = 0
            opcao = ""

            while opcao != "0":
                print("Menu Inventário")
                print("1 - Listar")
                print("2 - Coletar item")
                print("0 - Voltar")

                opcao = input("Escolha uma opção: ")

                if opcao == "1":
                    listar_inventario(inventario)

                elif opcao == "2":
                    item = input("Digite o nome do item: ")

                    if item == "0":
                        print("Coleta cancelada.")

                    else:
                        sucesso, mensagem = adicionar_item(inventario, item)
                        print(mensagem)

                        if sucesso == True:
                            turno_usado = 1
                            opcao = "0"

                elif opcao == "0":
                    print("Voltando...")

                else:
                    print("Opção inválida!")
            return turno_usado 
#Sair
        def sair(programa_aberto, partida_ativa):
            """Controla o retorno ao menu principal."""

            opcao = input("Você deseja voltar para o menu principal? S/N: ")

            while opcao != "S" and opcao != "s" and opcao != "N" and opcao != "n":
                print("Digite apenas S/N!")
                opcao = input("Você deseja voltar para o menu principal? S/N: ")

            if opcao == "S" or opcao == "s":
                programa_aberto = True
                partida_ativa = False
                print("Voltando para o menu principal!")

            else:
                print("Partida mantida!")

            return programa_aberto, partida_ativa

#Ações com confirmação e chamada de função:
        if opcao == "1":
            if confirmar_acao():
                ver_status(turno, oxigenio, integridade, energia, modulos_religados, estados, local_atual, inventario)

        elif opcao == "2":
            if confirmar_acao():
                print("1. Explorar corredor A1")
                print("2. Explorar corredor A2")

                opcao = input("Escolha sua opção: ")

                if opcao == "1" or opcao == "2":
                    oxigenio, integridade, turno_usado, mensagem = explorar_corredor(oxigenio, integridade)
                    print(mensagem)

                    if turno_usado == 1:
                        if opcao == "1":
                            print("A1 Explorado")
                        else:
                            print("A2 Explorado")
                else:
                    print("Valor inválido!")

        elif opcao == "3":
            if confirmar_acao():
                energia, integridade, turno_usado, mensagem = reparar(energia, integridade)
                print(mensagem)

        elif opcao == "4":
            if confirmar_acao():
                energia, turno_usado, mensagem = descansar(energia)
                print(mensagem)

        elif opcao == "5":
            if confirmar_acao():
                ver_objetivos()

        elif opcao == "6":
            if confirmar_acao():
                relatorio, contador_alertas = executar_diagnostico(energia, integridade, oxigenio)

                for modulo in relatorio:
                    print(modulo)

                print(f"Total de módulos em atenção: {contador_alertas}")

                if contador_alertas == 0:
                    print("Os três módulos estão estáveis")
                else:
                    print("Observe os recursos antes de realizar novas ações")

        elif opcao == "7":
            if confirmar_acao():
                turno_usado = menu_tripulantes(nomes, estados)

        elif opcao == "8":
            if confirmar_acao():
                turno_usado = inventario_func(inventario)

        elif opcao == "9":
            if confirmar_acao():
                relatorio = gerar_relatorio(oxigenio, integridade, energia, estados, inventario, turno, turnos_realizados, partida_ativa)
                for linha in relatorio:
                    print(linha)
        elif opcao == "0":  
            if confirmar_acao():
                programa_aberto, partida_ativa = sair(programa_aberto, partida_ativa)              
    
#Eventos:
        def aplicar_evento(turno, oxigenio, energia):
            """Aplica os eventos e atualiza os recursos."""
            mensagem = ""

            if turno % 4 == 0:
                oxigenio -= 10
                mensagem += "Vazamento Detectado, oxigenio - 10 "

            if turno % 5 == 0:
                energia -= 8
                if energia < 0:
                    energia = 0
                mensagem += "Curto-circuito Detectado, energia - 8 "

            if turno % 3 == 0 and turno % 4 != 0 and turno % 5 != 0:
                oxigenio += 6
                mensagem += "Suprimento Detectado, oxigenio + 6."

 #Limitadores:
            if oxigenio > 100:
                oxigenio = 100

            if oxigenio < 0:
                oxigenio = 0    

            if energia > 30: 
                energia = 30

            if energia < 0:
                energia = 0


            return oxigenio, energia, mensagem

        def verificar_fim(oxigenio, integridade, turnos_realizados):
            """Verifica se a partida terminou em derrota."""
            if oxigenio <= 0:
                return "derrota por oxigenio"

            elif integridade <= 0:
                return "derrota por integridade"

            elif turnos_realizados >= 20:
                return "derrota por turnos"

            else:
                return "continuar"


#Checagem de turnos e eventos 
        if turno_usado == 1:
            oxigenio, energia, mensagem = aplicar_evento(turno, oxigenio, energia)
            print(mensagem)

#Resumo Turno
            print(f"O que aconteceu no turno: {turno}")
            print(f"Oxigênio: {oxigenio}")
            print(f"Itegridade: {integridade}")
            print(f"Energia: {energia}")

            turnos_realizados += 1

            resultado_fim = verificar_fim(oxigenio, integridade, turnos_realizados)

            if resultado_fim != "continuar":
                print(resultado_fim)
                partida_ativa = False
                partida_encerrada = True
            else:
                print("Força guerreiro(a), a missão continua.")
                turno += 1
                    

    
