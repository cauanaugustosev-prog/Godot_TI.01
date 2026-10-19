def listar_tripulantes(nomes, estados):
    """Lista os nomes e estados dos tripulantes."""
    for i, nome in enumerate(nomes):
        print(i + 1, nome, estados[i])


def buscar_tripulante(nomes, nome):
    """Busca um tripulante pelo nome."""

    for i in range(len(nomes)):
        if nomes[i] == nome:
            return i
        elif nomes[i] == "Julia" and (nome == "julia" or nome == "JULIA"):
            return i
        elif nomes[i] == "Cesar" and (nome == "cesar" or nome == "CESAR"):
            return i
        elif nomes[i] == "Beronaldo" and (nome == "beronaldo" or nome == "BERONALDO"):
            return i
        elif nomes[i] == "Bela" and (nome == "bela" or nome == "BELA"):
            return i

    return -1

def resgatar_tripulante(estados, i):
    """Resgata um tripulante pelo índice."""
    if i < 0 or i >= len(estados):
        return False, "Número inválido!"

    if estados[i] == "resgatado":
        return False, "Tripulante já resgatado!"

    estados[i] = "resgatado"
    return True, "Tripulante resgatado com sucesso!"

def contar_resgatados(estados):
    """Conta quantos tripulantes foram resgatados."""
    quantidade = 0

    for estado in estados:
        if estado == "resgatado":
            quantidade += 1

    return quantidade

