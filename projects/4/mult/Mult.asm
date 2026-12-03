(INIT)
    @cnt
    M=0
    @R2
    M=0

    @R1
    D=M
    @END
    D;JEQ
(LOOP)
    @R0
    D=M
    @R2
    M=M+D
    @cnt
    M=M+1
    D=M
    @R1
    D=D-M
    @END
    D;JEQ
    @LOOP
    0;JMP


(END)
    @END
    0;JMP