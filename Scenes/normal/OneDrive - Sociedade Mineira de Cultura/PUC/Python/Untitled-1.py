n1 = int(input("Valor: "))
n2 = int(input("Valor: "))

A = n1
B = n2

resultado = 0
etapa = 0

while B > 0:
    if B % 2 != 0:
        resultado = resultado + A
    A = A + A
    B = B // 2

    etapa = etapa + 1

if (n1 < 0 and n2 > 0) or (n1 > 0 and n2 < 0):
    resultado = -resultado

if n1 == 0 or n2 == 0:
    resultado = 0

print("Produto:", resultado)
print("Etapas:", etapa)