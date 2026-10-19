from Tripulantes import contar_resgatados

def gerar_relatorio(oxigenio, integridade, energia, estados, inventario, turno, turnos_realizados, partida_ativa):
    """Gera o relatório da partida."""

    resgatados = contar_resgatados(estados)

    relatorio = []

    relatorio.append("RELATÓRIO DA PARTIDA")
    relatorio.append(f"Oxigênio: {oxigenio}")
    relatorio.append(f"Integridade: {integridade}")
    relatorio.append(f"Energia: {energia}")
    relatorio.append(f"Tripulantes resgatados: {resgatados}/4")
    relatorio.append(f"Ocupação do inventário: {len(inventario)}/5")

    if partida_ativa == True:
        relatorio.append(f"Próxima ação: turno {turno}")

    relatorio.append(f"Turnos realizados: {turnos_realizados}")

    return relatorio