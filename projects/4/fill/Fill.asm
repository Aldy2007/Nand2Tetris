(DETECT)
    @KBD
    D=M
    @NEED_PAINT
    D;JNE
    @NEED_CLEAR
    D;JEQ

(NEED_PAINT)
    @need_paint
    M=-1
    @FILL
    0;JMP

(NEED_CLEAR)
    @need_paint
    M=0
    @FILL
    0;JMP

(FILL)
    @SCREEN
    D=A
    @addr
    M=D
(LOOP)
    @need_paint
    D=M
    @addr
    A=M
    M=D
    @addr
    D=M
    @24575 //end of SCREEN
    D=D-A
    @ENDFILL
    D;JEQ
    @addr
    M=M+1
    @LOOP
    0;JMP
(ENDFILL)
    @DETECT
    0;JMP