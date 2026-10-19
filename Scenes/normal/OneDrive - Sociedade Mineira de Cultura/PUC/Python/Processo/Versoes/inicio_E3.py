# -*- coding: utf-8 -*-
#FAROL 7 — RESGATE EM ÓRBITA
#Narrativa: Tempestade solar atingiu a estação científica Farol 7, e a equipe de resgate IARA foi enviada.

#Vitória: até o final do turno 20, manter oxigênio e integridade acima de zero, religar os 3 módulos (Energia, Comunicações e Suporte de Vida), resgatar os 4 tripulantes e chegar à Doca

#Derrota: A missão termina em derrota se oxigênio chegar a 0, integridade chegar a 0 ou o turno 20 terminar sem que todos os objetivos de vitória tenham sido cumpridos.

#variáveis:
programa_aberto = True
partida_criada = False
partida_ativa = False
turno = 1
oxigenio = 100
integridade = 100
energia = 30
tripulantes_resgatados = 0
modulos_religados = 0 
local_atual = "Doca"

#Menu Principal:
while programa_aberto == True:
    print("Menu Principal")
    print("1. Nova Partida")
    print("2. Continuar Partida")
    print("3. Ver Instruções")
    print("0. Encerrar Programa")

    opcao = input("Escolha sua Opção: ")
    

    if str(opcao) == "":
        print("Valor Inválido")

#Nova Partida
    elif opcao == "1":
        opcao = input("Você deseja criar uma Nova Partida S/N: ")
        if opcao == "S" or opcao == "s":
            partida_criada = True
            #Agente:
            agente = input("Nome do Agente: ")
            while agente == "":
                print("Nome Inválido")
                agente = input("Nome do Agente: ")

            turno = 1
            oxigenio = 100
            integridade = 100
            energia = 30
            tripulantes_resgatados = 0
            modulos_religados = 0 
            local_atual = "Doca"
            partida_criada = True
            partida_ativa = True

        elif opcao == "N" or opcao == "n":
            partida_criada = False
            partida_ativa = False

#Continuar Partida
    elif opcao == "2":
        if partida_criada == True:
            partida_ativa = True
            print("Partida Carregada")
        else:
            print("Não há partida criada, vá em Nova Partida")

#Ver Instruções
    elif opcao == "3":
        print(f"Turno: {turno}")
        print(f"Oxigenio: {oxigenio}")
        print(f"Integridade {integridade}:")
        print(f"Energia: {energia}")
        print(f"Tripulantes Resgatados: {tripulantes_resgatados}")
        print(f"Módulos Religados: {modulos_religados}")
        print("Limites de turno: 20")
        print("Derrota: A missão termina em derrota se oxigênio chegar a 0, integridade chegar a 0 ou o turno 20 terminar sem que todos os objetivos de vitória tenham sido cumpridos.")

#Encerrar Programa
    elif opcao == "0":
        opcao = input("Você deseja fechar o programa? S/N: ")
        while opcao != "S" and opcao != "N":
            print("Apenas digite (S ou N maíusculo)")
            opcao = input("Você deseja fechar o programa? S/N: ")
        if opcao == "S":
            print("Programa Encerrado")
            programa_aberto = False
        else:
            print("Programa continua aberto")
    else:
        print("opção inválida, digite entre 0 e 3")

#Menu:
    while partida_ativa == True:
        partida_criada = True
        turno_usado = 0
        print ("Menu:")
        print(f"Turno: {turno} | Oxigênio: {oxigenio} | Integridade: {integridade} | Energia: {energia}")
        print ("1. Ver status")
        print ("2. Explorar corredor")
        print ("3. Reparar")
        print ("4. Descansar")
        print ("5. Ver objetivos")
        print ("6. Executar diagnóstico")
        print ("0. Voltar para o Menu principal")

        opcao = input("Escolha sua Opção: ")
#Opções do Menu:
#Ver status:
        if str(opcao) == "":
            print("Valor Inválido")

        elif opcao == "1":
            print(f"Turno: {turno}")
            print(f"Oxigenio: {oxigenio}")
            print(f"Integridade {integridade}:")
            print(f"Energia: {energia}")
            print(f"Tripulantes Resgatados: {tripulantes_resgatados}")
            print(f"Módulos Religados: {modulos_religados}")

    #Explorar corredor
        elif opcao == "2":
            oxigenio = oxigenio - 0
            integridade = integridade - 2
            print(f"Oxigênio - 5: {oxigenio} Integridade - 2: {integridade}")
            turno_usado = 1
            

    #Opções de Exploração:
            print("1. Explorar corredor A1")
            print("2. Explorar corredor A2")
            explorar = input("Explorar: ")
            if explorar == "1":
                print("1. A1, Explorado")
            elif explorar == "2":
                print("2. A2, Explorado")
            else:
                print("Valor Inválido")

    #Reparar
        elif opcao == "3":
                if energia < 5:
                    print(f"Energia Insuficiente {energia}, necessário 5")
                elif energia >= 5 and integridade < 100:
                    turno_usado = 1
                    energia -= 5
                    integridade += 10
                    print(f"Energia - 5: {energia} Integridade + 10: {integridade}")
                    if integridade > 100: #Limitador
                        integridade = 100
                        print("Máximo de Integridade atingido 100")
                else:
                    print("energia insuficiente, necessário 5 ou integridade máxima 100")
    #Descansar
        elif opcao == "4":
                if energia < 30:
                    turno_usado = 1
                    energia += 5
                    print(f"Energia + 5: {energia} Descansado")
                    if energia >= 30: #limitador
                        energia = 30
                        print(energia)
                        print("Máximo de Energia atingido 30")
                

    #Ver Objetivos
        elif opcao == "5":
            print("1. Resgatar os sobreviventes")
            print("2. Religar todos os módulos")
            print("3. Escapar com tudo para Vencer")
            print("4. Cuidado para não ficar sem oxigenio e integridade")

    #Executar diagnóstico
        elif opcao == "6":
            contador_alertas = 0
            print(f"Energia: {energia}|Integridade: {integridade}|Oxigênio: {oxigenio}")
            for i in range(1, 4):
                if i == 1:
                    print(f"{i} Energia:")
                    if energia >= 15:
                        print(f"{i} Energia|energia: {energia}|ESTÁVEL|Limite: 15")
                    else:
                        print(f"{i} Energia|energia: {energia}|ATENÇÃO|Limite: 15")
                        contador_alertas += 1
                elif i == 2:
                    print(f"{i} Comunicações:")
                    if integridade >= 50:
                        print(f"{i} Comunicações|integridade: {integridade}|ESTÁVEL|Limite: 50")
                    else:
                        print(f"{i} Comunicações|integridade: {integridade}|ATENÇÃO|Limite: 50")
                        contador_alertas += 1
                elif i == 3:
                    print(f"{i} Suporte de Vida:")
                    if oxigenio >= 50:
                        print(f"{i} Suporte de Vida|oxigenio: {oxigenio}|ESTÁVEL|Limite: 50")
                    else:
                        print(f"{i} Suporte de Vida|oxigenio: {oxigenio}|ATENÇÃO|Limite: 50")
                        contador_alertas += 1

            print(f"Total de módulos em atenção: {contador_alertas}")
            if contador_alertas == 0:
                print("Os três módulos estão estáveis")
            else:
                print("Observe os recursos antes de realizar novas ações")
                
      
    #Sair
        elif opcao == "0":
            opcao = input("Você deseja voltar para o menu principal? S/N: ")
            if opcao == "S" or opcao == "s":
                programa_aberto = True
                partida_ativa = False
                print("Voltar para o Menu principal")
            elif opcao == "N" or opcao == "n":
                print("Manter partida")
        else:
            print("Valor Inválido, digite entre 0 e 6")
    #Checagem de turnos
        if turno_usado == 1:
    #Eventos:
            if turno % 4 == 0:
                oxigenio -= 10
                print("Vazamento Detectado")
                print(f"Oxigenio - 10 ")
            elif turno % 5 == 0 and energia >= 0:
                energia -= 8
                if energia < 0:
                    energia = 0
                print("Curto-circuito Detectado")
                print(f"Energia - 8 ")
            elif turno % 3 == 0 and not turno % 4 == 0 and not turno % 5 == 0 and oxigenio <= 100:
                oxigenio += 6
                print("Suprimento")
                print(f"Oxigenio + 6")

        #Limitadores:
            if oxigenio > 100:
                oxigenio = 100
                print("Máximo de Oxigênio atingido")

            if energia > 30: 
                energia = 30
                print("Máximo de Energia atingido")

            if integridade > 100: 
                integridade = 100
                print("Máximo de Integridade atingido")

        #Simulação de Derrota:
            if oxigenio < 1:
                print("Sem Óxigenio, Você Morreu, inicie uma nova partida")
                partida_ativa = False
            if integridade < 1:
                print("Sem Integrade, Você Morreu, inicie uma nova partida")
                partida_ativa = False
        #Derrota por Turnos:
            print(f"Turno atual: {turno}")
            if turno > 20:
                print("derrota por turno, você atingiu o limite de turno, inicie uma nova partida")
                partida_ativa = False
        #Resumo Turno
            print(f"O que aconteceu no turno: {turno}")
            print(f"Oxigênio: {oxigenio}")
            print(f"Itegridade: {integridade}")
            print(f"Energia: {energia}")
            print(f"Força guerreiro(a), a missão continua.")

            turno += 1

    
