// Exemplo enxuto para demonstração da AST e Tabela de Símbolos
int x = 10;
float taxa = 1.5;
bool valido = x > 0 && !(x == 5);

if (valido) {
    int x = 20;          // shadowing válido no escopo do if
    float total = x * taxa;
    print(total);
} else {
    print(x);
}

while (x > 0) {
    x = x - 1;
}
