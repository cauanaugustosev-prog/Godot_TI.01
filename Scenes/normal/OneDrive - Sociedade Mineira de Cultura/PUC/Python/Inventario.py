def listar_inventario(inventario):
    """Mostra os itens do inventário."""

    if len(inventario) == 0:
        print("Inventário vazio!")

    else:
        for i, item in enumerate(inventario):
            print(i + 1, item)

    print(f"Ocupação: {len(inventario)}/5")


def adicionar_item(inventario, item):
    """Adiciona um item ao inventário."""

    if len(inventario) >= 5:
        return False, "Inventário cheio!"

    nome_valido = False

    for letra in item:
        if letra != " ":
            nome_valido = True

    if nome_valido == False:
        return False, "Nome inválido!"
    
    inventario.append(item)

    return True, "Item coletado com sucesso!"