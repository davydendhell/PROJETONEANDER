; =============================================
; Calculadora Criativa - NeanderWin
; Operações: soma, subtração, multiplicação, divisão
; Cada operação tem uma "história" explicando o resultado
; =============================================

ORG 0

LDA opcao       ; Carrega a opção escolhida
SUB um
JZ SOMA
SUB um
JZ SUBTRACAO
SUB um
JZ MULTIPLICA
JZ DIVISAO

HLT             ; Para o programa se opção inválida

; =============================================
; Rotina Soma
; =============================================
SOMA:
LDA num1
ADD num2
STA resultado
; História: "Você tinha 6 moedas, ganhou 2 de um amigo. Agora você tem 8 moedas."
HLT

; =============================================
; Rotina Subtração
; =============================================
SUBTRACAO:
LDA num1
SUB num2
STA resultado
; História: "Você tinha 6 maçãs, comeu 2. Agora sobraram 4 maçãs."
HLT

; =============================================
; Rotina Multiplicação
; =============================================
MULTIPLICA:
LDA zero
STA resultado
LDA num2
STA contador

LOOP_MULT:
LDA contador
JZ FIM_MULT
LDA resultado
ADD num1
STA resultado
LDA contador
SUB um
STA contador
JMP LOOP_MULT

FIM_MULT:
; História: "Você tem 6 sacos com 2 balas cada. Total de balas = 12."
HLT

; =============================================
; Rotina Divisão
; =============================================
DIVISAO:
LDA num1
STA dividendo
LDA zero
STA resultado

LOOP_DIV:
LDA dividendo
SUB num2
JN FIM_DIV
STA dividendo
LDA resultado
ADD um
STA resultado
JMP LOOP_DIV

FIM_DIV:
; História: "Você tem 12 chocolates e quer dividir igualmente entre 3 amigos. Cada um recebe 4 chocolates."
HLT

; =============================================
; Variáveis
; =============================================
ORG 80
num1:      DB 6      ; Primeiro número
num2:      DB 2      ; Segundo número
opcao:     DB 3      ; Escolha: 1=Soma, 2=Subtração, 3=Multiplicação, 4=Divisão
resultado: DB 0
contador:  DB 0
dividendo: DB 0
um:        DB 1
zero:      DB 0


