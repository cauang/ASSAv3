// Exemplo contendo múltiplos erros semânticos
int x = 10;
int x = 20;                    // erro: redeclaração no mesmo escopo
int inteiro = "texto";         // erro: tipo incompatível (string -> int)
int truncado = 3.14;           // erro: perda de precisão (float -> int)

y = x + 1;                     // erro: variável 'y' não declarada
int z = naoExiste + 5;         // erro: variável 'naoExiste' não declarada

if (x + 1) {                   // erro: condição de 'if' não é bool
    int interno = 42;
    print(interno);
}
print(interno);                // erro: 'interno' fora de escopo

while ("sempre") {             // erro: condição de 'while' não é bool
    float r = 10.0 % 2;        // erro: '%' exige int
    print(r);
}

int erroOp = "abc" - 1;        // erro: '-' exige operandos numéricos
bool erroLog = x && true;      // erro: '&&' exige operandos bool
int divZero = x / 0;           // erro: divisão por zero literal

break;                         // erro: 'break' fora de laço
print(inteiro);
print(truncado);
print(z);
print(erroOp);
print(erroLog);
print(divZero);
