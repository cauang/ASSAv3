/* Programa válido completo em MiniLang:
   demonstra tipos, expressões, condicionais, laços e escopos aninhados. */

int limite = 5;
float soma = 0;       // promoção implícita int -> float
string titulo = "Media" + " final: ";
bool ativo = true;

int entrada;
read(entrada);

// Laço for com escopo próprio para o contador 'i'
for (int i = 1; i <= limite; i = i + 1) {
    if (i % 2 == 0) {
        continue;
    }
    soma = soma + i;
    if (soma > 20.0) {
        break;
    }
}

// Laço while com bloco condicional aninhado e shadowing de variável
int contador = 0;
while (ativo && contador < entrada) {
    int limite = contador * 2;  // sombreia 'limite' global neste escopo
    if (limite >= 4) {
        ativo = false;
    } else if (limite == 2) {
        print(limite);
    } else {
        soma = soma + 0.5;
    }
    contador = contador + 1;
}

float media = soma / limite;
print(titulo);
print(media);
