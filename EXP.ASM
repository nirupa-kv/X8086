;Evaluating the expression:- (b^2-4ac)/2a
                OUTPUT 2500AD
.ORG 2000H
DATA SEGMENT
a DB 05H
b DB 03H
c DB 08H
ANS DW 0000H
RES DW 0000H
DATA ENDS
CODE SEGMENT
                ASSUME CS:CODE,DS:DATA
                MOV AX,DATA
                MOV DS,AX
                MOV AL,b
                MUL AL
                MOV ANS,AX
                MOV AL,a
                MOV BL,c
                MUL BL
                MOV BX,0004H
                MUL BX
                SUB ANS,AX
                MOV AL,a
                MOV BL,02H
                MUL BL
                MOV DX,0000H
                MOV BX,AX
                MOV AX,ANS
                DIV BX
                MOV RES,AX
CODE ENDS
END

