;To count the number of times an element repeats:

                OUTPUT 2500AD
.ORG 2000H
DATA SEGMENT
ARRAY DW 0001H,0025H,0090H,0002H,5200H,0003H,0001H
KEY DW 0001H
COUNT DB 07H
RESULT DB 00H
DATA ENDS
CODE SEGMENT
                ASSUME CS:CODE,DS:DATA
                MOV AX,DATA
                MOV DS,AX
                MOV DL,COUNT
                MOV SI,OFFSET ARRAY
                MOV DX,KEY
        L2: MOV AX,[SI]
                CMP AX,DX
                JZ L1
                INC SI
                INC SI
                LOOP L3
        L1: INC RESULT
                INC RESULT
        L3: DEC DL
                JNZ L2
                HLT
CODE ENDS
END

