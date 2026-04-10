;16-bit Division
                OUTPUT 2500AD
.ORG 2000H
DATA SEGMENT
NU1 DW AAAAH
NU2 DW BBBBH
QUO DW 0000H
REM DW 0000H
DATA ENDS
CODE SEGMENT
                ASSUME CS:CODE,DS:DATA
                MOV AX,DATA
                MOV DS,AX
                MOV AX,NU1
                MOV BX,NU2
                MOV DX,0000H
                DIV BX
                MOV QUO,AX
                MOV REM,DX
CODE ENDS
END