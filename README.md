# ULA de 8 bits em Verilog

Unidade Lógica e Aritmética de 8 bits desenvolvida para a disciplina de Circuitos Digitais.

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

Entradas: `A`, `B` (8 bits), `op` (3 bits) e `clk`.
Saídas: `Y` (resultado de 8 bits), `carry`, `overflow` e `zero`, registradas na borda do clock.

## Arquivos

**ULA**
- `ULA.v`: ULA principal (liga as operações, o MUX, as flags e os registradores de saída)
- `ULA_tb.v`: testbench da ULA
- `MUX.v`: multiplexador 8:1 de 8 bits que escolhe o resultado pelo `op`
- `flipflop_8b.v`: flip-flop D e registrador de 8 bits

**Aritméticas**
- `meio_soma.v`: meio somador
- `somador_completo.v`: somador completo
- `somador_8bits.v`: somador de 8 bits
- `subtrator_meio.v`: meio subtrator
- `subtrator_completo.v`: subtrator completo
- `subtrators_8bits.v`: subtrator de 8 bits
- `multiplicador.v`: multiplicador de 8 bits (resultado de 16 bits)

**Lógicas e comparação**
- `and.v`: AND de 8 bits
- `not.v`: NOT de 8 bits
- `xor_8bits.v`: XOR de 8 bits
- `Igualdade.v`: igualdade (A == B)
- `Desigualdade.v`: desigualdade (A != B)

## Autores

- Bruno Ribeiro Ramos
- Fabyano Santos Reis Avelar
