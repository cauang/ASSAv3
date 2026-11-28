# Analisador Léxico, Sintático e Semântico — MiniLang (Python + PLY)

Implementação completa de um analisador **léxico, sintático (LALR(1)) e semântico** para a mini-linguagem **MiniLang** (`.ml`), utilizando **Python 3** e o gerador **PLY (Python Lex-Yacc)**.

## Estrutura do Projeto

```text
ASSAv3/
├── main.py                      # CLI executável do analisador integrado
├── requirements.txt             # Dependências (ply==3.11)
├── RELATORIO.md                 # Relatório técnico completo da atividade
├── src/
│   ├── lexer.py                 # Especificação léxica (ply.lex — equiv. .flex)
│   ├── parser.py                # Especificação sintática GLC (ply.yacc — equiv. .cup)
│   ├── ast_nodes.py             # Nós da Árvore Sintática Abstrata (AST) e impressão em árvore
│   ├── symbol_table.py          # Tabela de Símbolos com escopos léxicos aninhados
│   ├── semantic.py              # Regras semânticas (escopo, tipos, controle de fluxo)
│   ├── analyzer.py              # Orquestrador integrado do pipeline
│   └── errors.py                # Diagnósticos formatados com linha, coluna e ponteiro
├── examples/
│   ├── valido_completo.ml       # Código válido completo (todos os recursos)
│   ├── valido_escopos.ml        # Código válido focado em escopos e shadowing
│   ├── invalido_lexico.ml       # Código com erros léxicos
│   ├── invalido_sintatico.ml    # Código com erros sintáticos
│   └── invalido_semantico.ml    # Código com erros semânticos
└── tests/
    └── test_analyzer.py         # Suíte de testes unitários automatizados
```

## Instalação e Execução

```bash
# 1. Criar ambiente virtual e instalar dependências
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt

# 2. Analisar um arquivo fonte (exibe AST, Tabela de Símbolos e diagnósticos)
.venv/bin/python main.py examples/valido_escopos.ml

# 3. Exibir também a tabela de tokens da fase léxica
.venv/bin/python main.py examples/valido_escopos.ml --tokens

# 4. Analisar arquivos com erros léxicos, sintáticos e semânticos
.venv/bin/python main.py examples/invalido_lexico.ml
.venv/bin/python main.py examples/invalido_sintatico.ml
.venv/bin/python main.py examples/invalido_semantico.ml

# 5. Executar a suíte de testes automatizados
.venv/bin/python -m unittest discover -s tests -v
```

Para a especificação formal da gramática (GLC), regras semânticas, arquitetura e exemplos de saída, consulte [RELATORIO.md](RELATORIO.md).
