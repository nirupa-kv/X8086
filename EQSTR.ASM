;To check if two strings are equal:
                OUTPUT 2500AD
.ORG 2000H
DATA SEGMENT
STRING1 DB "BEAUTIFUL"
STRING2 DB "HELLOHHAI"
COUNT1 DW 0009H
COUNT2 DW 0009H
DATA ENDS
CODE SEGMENT
                ASSUME CS:CODE,DS:DATA
                MOV AX,DATA
                MOV DS,AX
                MOV ES,AX
                MOV AX,COUNT1
                MOV DX,COUNT2
                CMP AX,DX
                JZ L1
                MOV RES,00H
                JMP L3
        L1:     MOV RES,01H
        L3:     HLT
CODE ENDS
END

