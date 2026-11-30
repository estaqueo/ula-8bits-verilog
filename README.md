# ULA de 8 bits em Verilog

Unidade Lógica e Aritmética de 8 bits desenvolvida para a disciplina de Circuitos Digitais 

## Operações

| op  | Operação      |
|-----|---------------|
| 000 | A + B         |
| 001 | A − B         |
| 010 | A × B (8 bits menos significativos) |
| 011 | A AND B       |
| 100 | NOT A         |
| 101 | A XOR B       |
| 110 | A == B        |
| 111 | A != B        |

Saídas: `y` (resultado), `carry`, `overflow` e `zero`.

## Arquivos

- `ula8.v`: módulos da ULA
- `ula8_tb.v`: testbench

## Autores

- Bruno Ribeiro Ramos
- Fabyano Santos Reis Avelar