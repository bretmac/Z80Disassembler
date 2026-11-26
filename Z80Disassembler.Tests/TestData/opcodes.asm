; opcodes.bin  offset 0 length 9421  org $8000

        ORG $8000

        NOP                      ; 8000  00
        DEC B                    ; 8001  05
        INC (HL)                 ; 8002  34
        LD (DE),A                ; 8003  12
        RLC B                    ; 8004  CB 00
        DB $ED,$00               ; 8006  ED 00  invalid ED opcode
        DEC B                    ; 8008  05
        INC (HL)                 ; 8009  34
        LD (DE),A                ; 800A  12
        DB $DD,$00               ; 800B  DD 00  NOP (non-standard encoding)
        DEC B                    ; 800D  05
        INC (HL)                 ; 800E  34
        LD (DE),A                ; 800F  12
        RLC (IX+$05),B           ; 8010  DD CB 05 00
        RLC (IX-$05),B           ; 8014  DD CB FB 00
        DB $FD,$00               ; 8018  FD 00  NOP (non-standard encoding)
        DEC B                    ; 801A  05
        INC (HL)                 ; 801B  34
        LD (DE),A                ; 801C  12
        RLC (IY+$05),B           ; 801D  FD CB 05 00
        RLC (IY-$05),B           ; 8021  FD CB FB 00
        LD BC,$3405              ; 8025  01 05 34
        LD (DE),A                ; 8028  12
        RLC C                    ; 8029  CB 01
        DB $ED,$01               ; 802B  ED 01  invalid ED opcode
        DEC B                    ; 802D  05
        INC (HL)                 ; 802E  34
        LD (DE),A                ; 802F  12
        DB $DD,$01,$05,$34       ; 8030  DD 01 05 34  LD BC,$3405 (non-standard encoding)
        LD (DE),A                ; 8034  12
        RLC (IX+$05),C           ; 8035  DD CB 05 01
        RLC (IX-$05),C           ; 8039  DD CB FB 01
        DB $FD,$01,$05,$34       ; 803D  FD 01 05 34  LD BC,$3405 (non-standard encoding)
        LD (DE),A                ; 8041  12
        RLC (IY+$05),C           ; 8042  FD CB 05 01
        RLC (IY-$05),C           ; 8046  FD CB FB 01
        LD (BC),A                ; 804A  02
        DEC B                    ; 804B  05
        INC (HL)                 ; 804C  34
        LD (DE),A                ; 804D  12
        RLC D                    ; 804E  CB 02
        DB $ED,$02               ; 8050  ED 02  invalid ED opcode
        DEC B                    ; 8052  05
        INC (HL)                 ; 8053  34
        LD (DE),A                ; 8054  12
        DB $DD,$02               ; 8055  DD 02  LD (BC),A (non-standard encoding)
        DEC B                    ; 8057  05
        INC (HL)                 ; 8058  34
        LD (DE),A                ; 8059  12
        RLC (IX+$05),D           ; 805A  DD CB 05 02
        RLC (IX-$05),D           ; 805E  DD CB FB 02
        DB $FD,$02               ; 8062  FD 02  LD (BC),A (non-standard encoding)
        DEC B                    ; 8064  05
        INC (HL)                 ; 8065  34
        LD (DE),A                ; 8066  12
        RLC (IY+$05),D           ; 8067  FD CB 05 02
        RLC (IY-$05),D           ; 806B  FD CB FB 02
        INC BC                   ; 806F  03
        DEC B                    ; 8070  05
        INC (HL)                 ; 8071  34
        LD (DE),A                ; 8072  12
        RLC E                    ; 8073  CB 03
        DB $ED,$03               ; 8075  ED 03  invalid ED opcode
        DEC B                    ; 8077  05
        INC (HL)                 ; 8078  34
        LD (DE),A                ; 8079  12
        DB $DD,$03               ; 807A  DD 03  INC BC (non-standard encoding)
        DEC B                    ; 807C  05
        INC (HL)                 ; 807D  34
        LD (DE),A                ; 807E  12
        RLC (IX+$05),E           ; 807F  DD CB 05 03
        RLC (IX-$05),E           ; 8083  DD CB FB 03
        DB $FD,$03               ; 8087  FD 03  INC BC (non-standard encoding)
        DEC B                    ; 8089  05
        INC (HL)                 ; 808A  34
        LD (DE),A                ; 808B  12
        RLC (IY+$05),E           ; 808C  FD CB 05 03
        RLC (IY-$05),E           ; 8090  FD CB FB 03
        INC B                    ; 8094  04
        DEC B                    ; 8095  05
        INC (HL)                 ; 8096  34
        LD (DE),A                ; 8097  12
        RLC H                    ; 8098  CB 04
        DB $ED,$04               ; 809A  ED 04  invalid ED opcode
        DEC B                    ; 809C  05
        INC (HL)                 ; 809D  34
        LD (DE),A                ; 809E  12
        DB $DD,$04               ; 809F  DD 04  INC B (non-standard encoding)
        DEC B                    ; 80A1  05
        INC (HL)                 ; 80A2  34
        LD (DE),A                ; 80A3  12
        RLC (IX+$05),H           ; 80A4  DD CB 05 04
        RLC (IX-$05),H           ; 80A8  DD CB FB 04
        DB $FD,$04               ; 80AC  FD 04  INC B (non-standard encoding)
        DEC B                    ; 80AE  05
        INC (HL)                 ; 80AF  34
        LD (DE),A                ; 80B0  12
        RLC (IY+$05),H           ; 80B1  FD CB 05 04
        RLC (IY-$05),H           ; 80B5  FD CB FB 04
        DEC B                    ; 80B9  05
        DEC B                    ; 80BA  05
        INC (HL)                 ; 80BB  34
        LD (DE),A                ; 80BC  12
        RLC L                    ; 80BD  CB 05
        DB $ED,$05               ; 80BF  ED 05  invalid ED opcode
        DEC B                    ; 80C1  05
        INC (HL)                 ; 80C2  34
        LD (DE),A                ; 80C3  12
        DB $DD,$05               ; 80C4  DD 05  DEC B (non-standard encoding)
        DEC B                    ; 80C6  05
        INC (HL)                 ; 80C7  34
        LD (DE),A                ; 80C8  12
        RLC (IX+$05),L           ; 80C9  DD CB 05 05
        RLC (IX-$05),L           ; 80CD  DD CB FB 05
        DB $FD,$05               ; 80D1  FD 05  DEC B (non-standard encoding)
        DEC B                    ; 80D3  05
        INC (HL)                 ; 80D4  34
        LD (DE),A                ; 80D5  12
        RLC (IY+$05),L           ; 80D6  FD CB 05 05
        RLC (IY-$05),L           ; 80DA  FD CB FB 05
        LD B,$05                 ; 80DE  06 05
        INC (HL)                 ; 80E0  34
        LD (DE),A                ; 80E1  12
        RLC (HL)                 ; 80E2  CB 06
        DB $ED,$06               ; 80E4  ED 06  invalid ED opcode
        DEC B                    ; 80E6  05
        INC (HL)                 ; 80E7  34
        LD (DE),A                ; 80E8  12
        DB $DD,$06,$05           ; 80E9  DD 06 05  LD B,$05 (non-standard encoding)
        INC (HL)                 ; 80EC  34
        LD (DE),A                ; 80ED  12
        RLC (IX+$05)             ; 80EE  DD CB 05 06
        RLC (IX-$05)             ; 80F2  DD CB FB 06
        DB $FD,$06,$05           ; 80F6  FD 06 05  LD B,$05 (non-standard encoding)
        INC (HL)                 ; 80F9  34
        LD (DE),A                ; 80FA  12
        RLC (IY+$05)             ; 80FB  FD CB 05 06
        RLC (IY-$05)             ; 80FF  FD CB FB 06
        RLCA                     ; 8103  07
        DEC B                    ; 8104  05
        INC (HL)                 ; 8105  34
        LD (DE),A                ; 8106  12
        RLC A                    ; 8107  CB 07
        DB $ED,$07               ; 8109  ED 07  invalid ED opcode
        DEC B                    ; 810B  05
        INC (HL)                 ; 810C  34
        LD (DE),A                ; 810D  12
        DB $DD,$07               ; 810E  DD 07  RLCA (non-standard encoding)
        DEC B                    ; 8110  05
        INC (HL)                 ; 8111  34
        LD (DE),A                ; 8112  12
        RLC (IX+$05),A           ; 8113  DD CB 05 07
        RLC (IX-$05),A           ; 8117  DD CB FB 07
        DB $FD,$07               ; 811B  FD 07  RLCA (non-standard encoding)
        DEC B                    ; 811D  05
        INC (HL)                 ; 811E  34
        LD (DE),A                ; 811F  12
        RLC (IY+$05),A           ; 8120  FD CB 05 07
        RLC (IY-$05),A           ; 8124  FD CB FB 07
        EX AF,AF'                ; 8128  08
        DEC B                    ; 8129  05
        INC (HL)                 ; 812A  34
        LD (DE),A                ; 812B  12
        RRC B                    ; 812C  CB 08
        DB $ED,$08               ; 812E  ED 08  invalid ED opcode
        DEC B                    ; 8130  05
        INC (HL)                 ; 8131  34
        LD (DE),A                ; 8132  12
        DB $DD,$08               ; 8133  DD 08  EX AF,AF' (non-standard encoding)
        DEC B                    ; 8135  05
        INC (HL)                 ; 8136  34
        LD (DE),A                ; 8137  12
        RRC (IX+$05),B           ; 8138  DD CB 05 08
        RRC (IX-$05),B           ; 813C  DD CB FB 08
        DB $FD,$08               ; 8140  FD 08  EX AF,AF' (non-standard encoding)
        DEC B                    ; 8142  05
        INC (HL)                 ; 8143  34
        LD (DE),A                ; 8144  12
        RRC (IY+$05),B           ; 8145  FD CB 05 08
        RRC (IY-$05),B           ; 8149  FD CB FB 08
        ADD HL,BC                ; 814D  09
        DEC B                    ; 814E  05
        INC (HL)                 ; 814F  34
        LD (DE),A                ; 8150  12
        RRC C                    ; 8151  CB 09
        DB $ED,$09               ; 8153  ED 09  invalid ED opcode
        DEC B                    ; 8155  05
        INC (HL)                 ; 8156  34
        LD (DE),A                ; 8157  12
        ADD IX,BC                ; 8158  DD 09
        DEC B                    ; 815A  05
        INC (HL)                 ; 815B  34
        LD (DE),A                ; 815C  12
        RRC (IX+$05),C           ; 815D  DD CB 05 09
        RRC (IX-$05),C           ; 8161  DD CB FB 09
        ADD IY,BC                ; 8165  FD 09
        DEC B                    ; 8167  05
        INC (HL)                 ; 8168  34
        LD (DE),A                ; 8169  12
        RRC (IY+$05),C           ; 816A  FD CB 05 09
        RRC (IY-$05),C           ; 816E  FD CB FB 09
        LD A,(BC)                ; 8172  0A
        DEC B                    ; 8173  05
        INC (HL)                 ; 8174  34
        LD (DE),A                ; 8175  12
        RRC D                    ; 8176  CB 0A
        DB $ED,$0A               ; 8178  ED 0A  invalid ED opcode
        DEC B                    ; 817A  05
        INC (HL)                 ; 817B  34
        LD (DE),A                ; 817C  12
        DB $DD,$0A               ; 817D  DD 0A  LD A,(BC) (non-standard encoding)
        DEC B                    ; 817F  05
        INC (HL)                 ; 8180  34
        LD (DE),A                ; 8181  12
        RRC (IX+$05),D           ; 8182  DD CB 05 0A
        RRC (IX-$05),D           ; 8186  DD CB FB 0A
        DB $FD,$0A               ; 818A  FD 0A  LD A,(BC) (non-standard encoding)
        DEC B                    ; 818C  05
        INC (HL)                 ; 818D  34
        LD (DE),A                ; 818E  12
        RRC (IY+$05),D           ; 818F  FD CB 05 0A
        RRC (IY-$05),D           ; 8193  FD CB FB 0A
        DEC BC                   ; 8197  0B
        DEC B                    ; 8198  05
        INC (HL)                 ; 8199  34
        LD (DE),A                ; 819A  12
        RRC E                    ; 819B  CB 0B
        DB $ED,$0B               ; 819D  ED 0B  invalid ED opcode
        DEC B                    ; 819F  05
        INC (HL)                 ; 81A0  34
        LD (DE),A                ; 81A1  12
        DB $DD,$0B               ; 81A2  DD 0B  DEC BC (non-standard encoding)
        DEC B                    ; 81A4  05
        INC (HL)                 ; 81A5  34
        LD (DE),A                ; 81A6  12
        RRC (IX+$05),E           ; 81A7  DD CB 05 0B
        RRC (IX-$05),E           ; 81AB  DD CB FB 0B
        DB $FD,$0B               ; 81AF  FD 0B  DEC BC (non-standard encoding)
        DEC B                    ; 81B1  05
        INC (HL)                 ; 81B2  34
        LD (DE),A                ; 81B3  12
        RRC (IY+$05),E           ; 81B4  FD CB 05 0B
        RRC (IY-$05),E           ; 81B8  FD CB FB 0B
        INC C                    ; 81BC  0C
        DEC B                    ; 81BD  05
        INC (HL)                 ; 81BE  34
        LD (DE),A                ; 81BF  12
        RRC H                    ; 81C0  CB 0C
        DB $ED,$0C               ; 81C2  ED 0C  invalid ED opcode
        DEC B                    ; 81C4  05
        INC (HL)                 ; 81C5  34
        LD (DE),A                ; 81C6  12
        DB $DD,$0C               ; 81C7  DD 0C  INC C (non-standard encoding)
        DEC B                    ; 81C9  05
        INC (HL)                 ; 81CA  34
        LD (DE),A                ; 81CB  12
        RRC (IX+$05),H           ; 81CC  DD CB 05 0C
        RRC (IX-$05),H           ; 81D0  DD CB FB 0C
        DB $FD,$0C               ; 81D4  FD 0C  INC C (non-standard encoding)
        DEC B                    ; 81D6  05
        INC (HL)                 ; 81D7  34
        LD (DE),A                ; 81D8  12
        RRC (IY+$05),H           ; 81D9  FD CB 05 0C
        RRC (IY-$05),H           ; 81DD  FD CB FB 0C
        DEC C                    ; 81E1  0D
        DEC B                    ; 81E2  05
        INC (HL)                 ; 81E3  34
        LD (DE),A                ; 81E4  12
        RRC L                    ; 81E5  CB 0D
        DB $ED,$0D               ; 81E7  ED 0D  invalid ED opcode
        DEC B                    ; 81E9  05
        INC (HL)                 ; 81EA  34
        LD (DE),A                ; 81EB  12
        DB $DD,$0D               ; 81EC  DD 0D  DEC C (non-standard encoding)
        DEC B                    ; 81EE  05
        INC (HL)                 ; 81EF  34
        LD (DE),A                ; 81F0  12
        RRC (IX+$05),L           ; 81F1  DD CB 05 0D
        RRC (IX-$05),L           ; 81F5  DD CB FB 0D
        DB $FD,$0D               ; 81F9  FD 0D  DEC C (non-standard encoding)
        DEC B                    ; 81FB  05
        INC (HL)                 ; 81FC  34
        LD (DE),A                ; 81FD  12
        RRC (IY+$05),L           ; 81FE  FD CB 05 0D
        RRC (IY-$05),L           ; 8202  FD CB FB 0D
        LD C,$05                 ; 8206  0E 05
        INC (HL)                 ; 8208  34
        LD (DE),A                ; 8209  12
        RRC (HL)                 ; 820A  CB 0E
        DB $ED,$0E               ; 820C  ED 0E  invalid ED opcode
        DEC B                    ; 820E  05
        INC (HL)                 ; 820F  34
        LD (DE),A                ; 8210  12
        DB $DD,$0E,$05           ; 8211  DD 0E 05  LD C,$05 (non-standard encoding)
        INC (HL)                 ; 8214  34
        LD (DE),A                ; 8215  12
        RRC (IX+$05)             ; 8216  DD CB 05 0E
        RRC (IX-$05)             ; 821A  DD CB FB 0E
        DB $FD,$0E,$05           ; 821E  FD 0E 05  LD C,$05 (non-standard encoding)
        INC (HL)                 ; 8221  34
        LD (DE),A                ; 8222  12
        RRC (IY+$05)             ; 8223  FD CB 05 0E
        RRC (IY-$05)             ; 8227  FD CB FB 0E
        RRCA                     ; 822B  0F
        DEC B                    ; 822C  05
        INC (HL)                 ; 822D  34
        LD (DE),A                ; 822E  12
        RRC A                    ; 822F  CB 0F
        DB $ED,$0F               ; 8231  ED 0F  invalid ED opcode
        DEC B                    ; 8233  05
        INC (HL)                 ; 8234  34
        LD (DE),A                ; 8235  12
        DB $DD,$0F               ; 8236  DD 0F  RRCA (non-standard encoding)
        DEC B                    ; 8238  05
        INC (HL)                 ; 8239  34
        LD (DE),A                ; 823A  12
        RRC (IX+$05),A           ; 823B  DD CB 05 0F
        RRC (IX-$05),A           ; 823F  DD CB FB 0F
        DB $FD,$0F               ; 8243  FD 0F  RRCA (non-standard encoding)
        DEC B                    ; 8245  05
        INC (HL)                 ; 8246  34
        LD (DE),A                ; 8247  12
        RRC (IY+$05),A           ; 8248  FD CB 05 0F
        RRC (IY-$05),A           ; 824C  FD CB FB 0F
        DJNZ $8257               ; 8250  10 05
        INC (HL)                 ; 8252  34
        LD (DE),A                ; 8253  12
        RL B                     ; 8254  CB 10
        DB $ED,$10               ; 8256  ED 10  invalid ED opcode
        DEC B                    ; 8258  05
        INC (HL)                 ; 8259  34
        LD (DE),A                ; 825A  12
        DB $DD,$10,$05           ; 825B  DD 10 05  DJNZ $8263 (non-standard encoding)
        INC (HL)                 ; 825E  34
        LD (DE),A                ; 825F  12
        RL (IX+$05),B            ; 8260  DD CB 05 10
        RL (IX-$05),B            ; 8264  DD CB FB 10
        DB $FD,$10,$05           ; 8268  FD 10 05  DJNZ $8270 (non-standard encoding)
        INC (HL)                 ; 826B  34
        LD (DE),A                ; 826C  12
        RL (IY+$05),B            ; 826D  FD CB 05 10
        RL (IY-$05),B            ; 8271  FD CB FB 10
        LD DE,$3405              ; 8275  11 05 34
        LD (DE),A                ; 8278  12
        RL C                     ; 8279  CB 11
        DB $ED,$11               ; 827B  ED 11  invalid ED opcode
        DEC B                    ; 827D  05
        INC (HL)                 ; 827E  34
        LD (DE),A                ; 827F  12
        DB $DD,$11,$05,$34       ; 8280  DD 11 05 34  LD DE,$3405 (non-standard encoding)
        LD (DE),A                ; 8284  12
        RL (IX+$05),C            ; 8285  DD CB 05 11
        RL (IX-$05),C            ; 8289  DD CB FB 11
        DB $FD,$11,$05,$34       ; 828D  FD 11 05 34  LD DE,$3405 (non-standard encoding)
        LD (DE),A                ; 8291  12
        RL (IY+$05),C            ; 8292  FD CB 05 11
        RL (IY-$05),C            ; 8296  FD CB FB 11
        LD (DE),A                ; 829A  12
        DEC B                    ; 829B  05
        INC (HL)                 ; 829C  34
        LD (DE),A                ; 829D  12
        RL D                     ; 829E  CB 12
        DB $ED,$12               ; 82A0  ED 12  invalid ED opcode
        DEC B                    ; 82A2  05
        INC (HL)                 ; 82A3  34
        LD (DE),A                ; 82A4  12
        DB $DD,$12               ; 82A5  DD 12  LD (DE),A (non-standard encoding)
        DEC B                    ; 82A7  05
        INC (HL)                 ; 82A8  34
        LD (DE),A                ; 82A9  12
        RL (IX+$05),D            ; 82AA  DD CB 05 12
        RL (IX-$05),D            ; 82AE  DD CB FB 12
        DB $FD,$12               ; 82B2  FD 12  LD (DE),A (non-standard encoding)
        DEC B                    ; 82B4  05
        INC (HL)                 ; 82B5  34
        LD (DE),A                ; 82B6  12
        RL (IY+$05),D            ; 82B7  FD CB 05 12
        RL (IY-$05),D            ; 82BB  FD CB FB 12
        INC DE                   ; 82BF  13
        DEC B                    ; 82C0  05
        INC (HL)                 ; 82C1  34
        LD (DE),A                ; 82C2  12
        RL E                     ; 82C3  CB 13
        DB $ED,$13               ; 82C5  ED 13  invalid ED opcode
        DEC B                    ; 82C7  05
        INC (HL)                 ; 82C8  34
        LD (DE),A                ; 82C9  12
        DB $DD,$13               ; 82CA  DD 13  INC DE (non-standard encoding)
        DEC B                    ; 82CC  05
        INC (HL)                 ; 82CD  34
        LD (DE),A                ; 82CE  12
        RL (IX+$05),E            ; 82CF  DD CB 05 13
        RL (IX-$05),E            ; 82D3  DD CB FB 13
        DB $FD,$13               ; 82D7  FD 13  INC DE (non-standard encoding)
        DEC B                    ; 82D9  05
        INC (HL)                 ; 82DA  34
        LD (DE),A                ; 82DB  12
        RL (IY+$05),E            ; 82DC  FD CB 05 13
        RL (IY-$05),E            ; 82E0  FD CB FB 13
        INC D                    ; 82E4  14
        DEC B                    ; 82E5  05
        INC (HL)                 ; 82E6  34
        LD (DE),A                ; 82E7  12
        RL H                     ; 82E8  CB 14
        DB $ED,$14               ; 82EA  ED 14  invalid ED opcode
        DEC B                    ; 82EC  05
        INC (HL)                 ; 82ED  34
        LD (DE),A                ; 82EE  12
        DB $DD,$14               ; 82EF  DD 14  INC D (non-standard encoding)
        DEC B                    ; 82F1  05
        INC (HL)                 ; 82F2  34
        LD (DE),A                ; 82F3  12
        RL (IX+$05),H            ; 82F4  DD CB 05 14
        RL (IX-$05),H            ; 82F8  DD CB FB 14
        DB $FD,$14               ; 82FC  FD 14  INC D (non-standard encoding)
        DEC B                    ; 82FE  05
        INC (HL)                 ; 82FF  34
        LD (DE),A                ; 8300  12
        RL (IY+$05),H            ; 8301  FD CB 05 14
        RL (IY-$05),H            ; 8305  FD CB FB 14
        DEC D                    ; 8309  15
        DEC B                    ; 830A  05
        INC (HL)                 ; 830B  34
        LD (DE),A                ; 830C  12
        RL L                     ; 830D  CB 15
        DB $ED,$15               ; 830F  ED 15  invalid ED opcode
        DEC B                    ; 8311  05
        INC (HL)                 ; 8312  34
        LD (DE),A                ; 8313  12
        DB $DD,$15               ; 8314  DD 15  DEC D (non-standard encoding)
        DEC B                    ; 8316  05
        INC (HL)                 ; 8317  34
        LD (DE),A                ; 8318  12
        RL (IX+$05),L            ; 8319  DD CB 05 15
        RL (IX-$05),L            ; 831D  DD CB FB 15
        DB $FD,$15               ; 8321  FD 15  DEC D (non-standard encoding)
        DEC B                    ; 8323  05
        INC (HL)                 ; 8324  34
        LD (DE),A                ; 8325  12
        RL (IY+$05),L            ; 8326  FD CB 05 15
        RL (IY-$05),L            ; 832A  FD CB FB 15
        LD D,$05                 ; 832E  16 05
        INC (HL)                 ; 8330  34
        LD (DE),A                ; 8331  12
        RL (HL)                  ; 8332  CB 16
        DB $ED,$16               ; 8334  ED 16  invalid ED opcode
        DEC B                    ; 8336  05
        INC (HL)                 ; 8337  34
        LD (DE),A                ; 8338  12
        DB $DD,$16,$05           ; 8339  DD 16 05  LD D,$05 (non-standard encoding)
        INC (HL)                 ; 833C  34
        LD (DE),A                ; 833D  12
        RL (IX+$05)              ; 833E  DD CB 05 16
        RL (IX-$05)              ; 8342  DD CB FB 16
        DB $FD,$16,$05           ; 8346  FD 16 05  LD D,$05 (non-standard encoding)
        INC (HL)                 ; 8349  34
        LD (DE),A                ; 834A  12
        RL (IY+$05)              ; 834B  FD CB 05 16
        RL (IY-$05)              ; 834F  FD CB FB 16
        RLA                      ; 8353  17
        DEC B                    ; 8354  05
        INC (HL)                 ; 8355  34
        LD (DE),A                ; 8356  12
        RL A                     ; 8357  CB 17
        DB $ED,$17               ; 8359  ED 17  invalid ED opcode
        DEC B                    ; 835B  05
        INC (HL)                 ; 835C  34
        LD (DE),A                ; 835D  12
        DB $DD,$17               ; 835E  DD 17  RLA (non-standard encoding)
        DEC B                    ; 8360  05
        INC (HL)                 ; 8361  34
        LD (DE),A                ; 8362  12
        RL (IX+$05),A            ; 8363  DD CB 05 17
        RL (IX-$05),A            ; 8367  DD CB FB 17
        DB $FD,$17               ; 836B  FD 17  RLA (non-standard encoding)
        DEC B                    ; 836D  05
        INC (HL)                 ; 836E  34
        LD (DE),A                ; 836F  12
        RL (IY+$05),A            ; 8370  FD CB 05 17
        RL (IY-$05),A            ; 8374  FD CB FB 17
        JR $837F                 ; 8378  18 05
        INC (HL)                 ; 837A  34
        LD (DE),A                ; 837B  12
        RR B                     ; 837C  CB 18
        DB $ED,$18               ; 837E  ED 18  invalid ED opcode
        DEC B                    ; 8380  05
        INC (HL)                 ; 8381  34
        LD (DE),A                ; 8382  12
        DB $DD,$18,$05           ; 8383  DD 18 05  JR $838B (non-standard encoding)
        INC (HL)                 ; 8386  34
        LD (DE),A                ; 8387  12
        RR (IX+$05),B            ; 8388  DD CB 05 18
        RR (IX-$05),B            ; 838C  DD CB FB 18
        DB $FD,$18,$05           ; 8390  FD 18 05  JR $8398 (non-standard encoding)
        INC (HL)                 ; 8393  34
        LD (DE),A                ; 8394  12
        RR (IY+$05),B            ; 8395  FD CB 05 18
        RR (IY-$05),B            ; 8399  FD CB FB 18
        ADD HL,DE                ; 839D  19
        DEC B                    ; 839E  05
        INC (HL)                 ; 839F  34
        LD (DE),A                ; 83A0  12
        RR C                     ; 83A1  CB 19
        DB $ED,$19               ; 83A3  ED 19  invalid ED opcode
        DEC B                    ; 83A5  05
        INC (HL)                 ; 83A6  34
        LD (DE),A                ; 83A7  12
        ADD IX,DE                ; 83A8  DD 19
        DEC B                    ; 83AA  05
        INC (HL)                 ; 83AB  34
        LD (DE),A                ; 83AC  12
        RR (IX+$05),C            ; 83AD  DD CB 05 19
        RR (IX-$05),C            ; 83B1  DD CB FB 19
        ADD IY,DE                ; 83B5  FD 19
        DEC B                    ; 83B7  05
        INC (HL)                 ; 83B8  34
        LD (DE),A                ; 83B9  12
        RR (IY+$05),C            ; 83BA  FD CB 05 19
        RR (IY-$05),C            ; 83BE  FD CB FB 19
        LD A,(DE)                ; 83C2  1A
        DEC B                    ; 83C3  05
        INC (HL)                 ; 83C4  34
        LD (DE),A                ; 83C5  12
        RR D                     ; 83C6  CB 1A
        DB $ED,$1A               ; 83C8  ED 1A  invalid ED opcode
        DEC B                    ; 83CA  05
        INC (HL)                 ; 83CB  34
        LD (DE),A                ; 83CC  12
        DB $DD,$1A               ; 83CD  DD 1A  LD A,(DE) (non-standard encoding)
        DEC B                    ; 83CF  05
        INC (HL)                 ; 83D0  34
        LD (DE),A                ; 83D1  12
        RR (IX+$05),D            ; 83D2  DD CB 05 1A
        RR (IX-$05),D            ; 83D6  DD CB FB 1A
        DB $FD,$1A               ; 83DA  FD 1A  LD A,(DE) (non-standard encoding)
        DEC B                    ; 83DC  05
        INC (HL)                 ; 83DD  34
        LD (DE),A                ; 83DE  12
        RR (IY+$05),D            ; 83DF  FD CB 05 1A
        RR (IY-$05),D            ; 83E3  FD CB FB 1A
        DEC DE                   ; 83E7  1B
        DEC B                    ; 83E8  05
        INC (HL)                 ; 83E9  34
        LD (DE),A                ; 83EA  12
        RR E                     ; 83EB  CB 1B
        DB $ED,$1B               ; 83ED  ED 1B  invalid ED opcode
        DEC B                    ; 83EF  05
        INC (HL)                 ; 83F0  34
        LD (DE),A                ; 83F1  12
        DB $DD,$1B               ; 83F2  DD 1B  DEC DE (non-standard encoding)
        DEC B                    ; 83F4  05
        INC (HL)                 ; 83F5  34
        LD (DE),A                ; 83F6  12
        RR (IX+$05),E            ; 83F7  DD CB 05 1B
        RR (IX-$05),E            ; 83FB  DD CB FB 1B
        DB $FD,$1B               ; 83FF  FD 1B  DEC DE (non-standard encoding)
        DEC B                    ; 8401  05
        INC (HL)                 ; 8402  34
        LD (DE),A                ; 8403  12
        RR (IY+$05),E            ; 8404  FD CB 05 1B
        RR (IY-$05),E            ; 8408  FD CB FB 1B
        INC E                    ; 840C  1C
        DEC B                    ; 840D  05
        INC (HL)                 ; 840E  34
        LD (DE),A                ; 840F  12
        RR H                     ; 8410  CB 1C
        DB $ED,$1C               ; 8412  ED 1C  invalid ED opcode
        DEC B                    ; 8414  05
        INC (HL)                 ; 8415  34
        LD (DE),A                ; 8416  12
        DB $DD,$1C               ; 8417  DD 1C  INC E (non-standard encoding)
        DEC B                    ; 8419  05
        INC (HL)                 ; 841A  34
        LD (DE),A                ; 841B  12
        RR (IX+$05),H            ; 841C  DD CB 05 1C
        RR (IX-$05),H            ; 8420  DD CB FB 1C
        DB $FD,$1C               ; 8424  FD 1C  INC E (non-standard encoding)
        DEC B                    ; 8426  05
        INC (HL)                 ; 8427  34
        LD (DE),A                ; 8428  12
        RR (IY+$05),H            ; 8429  FD CB 05 1C
        RR (IY-$05),H            ; 842D  FD CB FB 1C
        DEC E                    ; 8431  1D
        DEC B                    ; 8432  05
        INC (HL)                 ; 8433  34
        LD (DE),A                ; 8434  12
        RR L                     ; 8435  CB 1D
        DB $ED,$1D               ; 8437  ED 1D  invalid ED opcode
        DEC B                    ; 8439  05
        INC (HL)                 ; 843A  34
        LD (DE),A                ; 843B  12
        DB $DD,$1D               ; 843C  DD 1D  DEC E (non-standard encoding)
        DEC B                    ; 843E  05
        INC (HL)                 ; 843F  34
        LD (DE),A                ; 8440  12
        RR (IX+$05),L            ; 8441  DD CB 05 1D
        RR (IX-$05),L            ; 8445  DD CB FB 1D
        DB $FD,$1D               ; 8449  FD 1D  DEC E (non-standard encoding)
        DEC B                    ; 844B  05
        INC (HL)                 ; 844C  34
        LD (DE),A                ; 844D  12
        RR (IY+$05),L            ; 844E  FD CB 05 1D
        RR (IY-$05),L            ; 8452  FD CB FB 1D
        LD E,$05                 ; 8456  1E 05
        INC (HL)                 ; 8458  34
        LD (DE),A                ; 8459  12
        RR (HL)                  ; 845A  CB 1E
        DB $ED,$1E               ; 845C  ED 1E  invalid ED opcode
        DEC B                    ; 845E  05
        INC (HL)                 ; 845F  34
        LD (DE),A                ; 8460  12
        DB $DD,$1E,$05           ; 8461  DD 1E 05  LD E,$05 (non-standard encoding)
        INC (HL)                 ; 8464  34
        LD (DE),A                ; 8465  12
        RR (IX+$05)              ; 8466  DD CB 05 1E
        RR (IX-$05)              ; 846A  DD CB FB 1E
        DB $FD,$1E,$05           ; 846E  FD 1E 05  LD E,$05 (non-standard encoding)
        INC (HL)                 ; 8471  34
        LD (DE),A                ; 8472  12
        RR (IY+$05)              ; 8473  FD CB 05 1E
        RR (IY-$05)              ; 8477  FD CB FB 1E
        RRA                      ; 847B  1F
        DEC B                    ; 847C  05
        INC (HL)                 ; 847D  34
        LD (DE),A                ; 847E  12
        RR A                     ; 847F  CB 1F
        DB $ED,$1F               ; 8481  ED 1F  invalid ED opcode
        DEC B                    ; 8483  05
        INC (HL)                 ; 8484  34
        LD (DE),A                ; 8485  12
        DB $DD,$1F               ; 8486  DD 1F  RRA (non-standard encoding)
        DEC B                    ; 8488  05
        INC (HL)                 ; 8489  34
        LD (DE),A                ; 848A  12
        RR (IX+$05),A            ; 848B  DD CB 05 1F
        RR (IX-$05),A            ; 848F  DD CB FB 1F
        DB $FD,$1F               ; 8493  FD 1F  RRA (non-standard encoding)
        DEC B                    ; 8495  05
        INC (HL)                 ; 8496  34
        LD (DE),A                ; 8497  12
        RR (IY+$05),A            ; 8498  FD CB 05 1F
        RR (IY-$05),A            ; 849C  FD CB FB 1F
        JR NZ,$84A7              ; 84A0  20 05
        INC (HL)                 ; 84A2  34
        LD (DE),A                ; 84A3  12
        SLA B                    ; 84A4  CB 20
        DB $ED,$20               ; 84A6  ED 20  invalid ED opcode
        DEC B                    ; 84A8  05
        INC (HL)                 ; 84A9  34
        LD (DE),A                ; 84AA  12
        DB $DD,$20,$05           ; 84AB  DD 20 05  JR NZ,$84B3 (non-standard encoding)
        INC (HL)                 ; 84AE  34
        LD (DE),A                ; 84AF  12
        SLA (IX+$05),B           ; 84B0  DD CB 05 20
        SLA (IX-$05),B           ; 84B4  DD CB FB 20
        DB $FD,$20,$05           ; 84B8  FD 20 05  JR NZ,$84C0 (non-standard encoding)
        INC (HL)                 ; 84BB  34
        LD (DE),A                ; 84BC  12
        SLA (IY+$05),B           ; 84BD  FD CB 05 20
        SLA (IY-$05),B           ; 84C1  FD CB FB 20
        LD HL,$3405              ; 84C5  21 05 34
        LD (DE),A                ; 84C8  12
        SLA C                    ; 84C9  CB 21
        DB $ED,$21               ; 84CB  ED 21  invalid ED opcode
        DEC B                    ; 84CD  05
        INC (HL)                 ; 84CE  34
        LD (DE),A                ; 84CF  12
        LD IX,$3405              ; 84D0  DD 21 05 34
        LD (DE),A                ; 84D4  12
        SLA (IX+$05),C           ; 84D5  DD CB 05 21
        SLA (IX-$05),C           ; 84D9  DD CB FB 21
        LD IY,$3405              ; 84DD  FD 21 05 34
        LD (DE),A                ; 84E1  12
        SLA (IY+$05),C           ; 84E2  FD CB 05 21
        SLA (IY-$05),C           ; 84E6  FD CB FB 21
        LD ($3405),HL            ; 84EA  22 05 34
        LD (DE),A                ; 84ED  12
        SLA D                    ; 84EE  CB 22
        DB $ED,$22               ; 84F0  ED 22  invalid ED opcode
        DEC B                    ; 84F2  05
        INC (HL)                 ; 84F3  34
        LD (DE),A                ; 84F4  12
        LD ($3405),IX            ; 84F5  DD 22 05 34
        LD (DE),A                ; 84F9  12
        SLA (IX+$05),D           ; 84FA  DD CB 05 22
        SLA (IX-$05),D           ; 84FE  DD CB FB 22
        LD ($3405),IY            ; 8502  FD 22 05 34
        LD (DE),A                ; 8506  12
        SLA (IY+$05),D           ; 8507  FD CB 05 22
        SLA (IY-$05),D           ; 850B  FD CB FB 22
        INC HL                   ; 850F  23
        DEC B                    ; 8510  05
        INC (HL)                 ; 8511  34
        LD (DE),A                ; 8512  12
        SLA E                    ; 8513  CB 23
        DB $ED,$23               ; 8515  ED 23  invalid ED opcode
        DEC B                    ; 8517  05
        INC (HL)                 ; 8518  34
        LD (DE),A                ; 8519  12
        INC IX                   ; 851A  DD 23
        DEC B                    ; 851C  05
        INC (HL)                 ; 851D  34
        LD (DE),A                ; 851E  12
        SLA (IX+$05),E           ; 851F  DD CB 05 23
        SLA (IX-$05),E           ; 8523  DD CB FB 23
        INC IY                   ; 8527  FD 23
        DEC B                    ; 8529  05
        INC (HL)                 ; 852A  34
        LD (DE),A                ; 852B  12
        SLA (IY+$05),E           ; 852C  FD CB 05 23
        SLA (IY-$05),E           ; 8530  FD CB FB 23
        INC H                    ; 8534  24
        DEC B                    ; 8535  05
        INC (HL)                 ; 8536  34
        LD (DE),A                ; 8537  12
        SLA H                    ; 8538  CB 24
        DB $ED,$24               ; 853A  ED 24  invalid ED opcode
        DEC B                    ; 853C  05
        INC (HL)                 ; 853D  34
        LD (DE),A                ; 853E  12
        INC IXH                  ; 853F  DD 24
        DEC B                    ; 8541  05
        INC (HL)                 ; 8542  34
        LD (DE),A                ; 8543  12
        SLA (IX+$05),H           ; 8544  DD CB 05 24
        SLA (IX-$05),H           ; 8548  DD CB FB 24
        INC IYH                  ; 854C  FD 24
        DEC B                    ; 854E  05
        INC (HL)                 ; 854F  34
        LD (DE),A                ; 8550  12
        SLA (IY+$05),H           ; 8551  FD CB 05 24
        SLA (IY-$05),H           ; 8555  FD CB FB 24
        DEC H                    ; 8559  25
        DEC B                    ; 855A  05
        INC (HL)                 ; 855B  34
        LD (DE),A                ; 855C  12
        SLA L                    ; 855D  CB 25
        DB $ED,$25               ; 855F  ED 25  invalid ED opcode
        DEC B                    ; 8561  05
        INC (HL)                 ; 8562  34
        LD (DE),A                ; 8563  12
        DEC IXH                  ; 8564  DD 25
        DEC B                    ; 8566  05
        INC (HL)                 ; 8567  34
        LD (DE),A                ; 8568  12
        SLA (IX+$05),L           ; 8569  DD CB 05 25
        SLA (IX-$05),L           ; 856D  DD CB FB 25
        DEC IYH                  ; 8571  FD 25
        DEC B                    ; 8573  05
        INC (HL)                 ; 8574  34
        LD (DE),A                ; 8575  12
        SLA (IY+$05),L           ; 8576  FD CB 05 25
        SLA (IY-$05),L           ; 857A  FD CB FB 25
        LD H,$05                 ; 857E  26 05
        INC (HL)                 ; 8580  34
        LD (DE),A                ; 8581  12
        SLA (HL)                 ; 8582  CB 26
        DB $ED,$26               ; 8584  ED 26  invalid ED opcode
        DEC B                    ; 8586  05
        INC (HL)                 ; 8587  34
        LD (DE),A                ; 8588  12
        LD IXH,$05               ; 8589  DD 26 05
        INC (HL)                 ; 858C  34
        LD (DE),A                ; 858D  12
        SLA (IX+$05)             ; 858E  DD CB 05 26
        SLA (IX-$05)             ; 8592  DD CB FB 26
        LD IYH,$05               ; 8596  FD 26 05
        INC (HL)                 ; 8599  34
        LD (DE),A                ; 859A  12
        SLA (IY+$05)             ; 859B  FD CB 05 26
        SLA (IY-$05)             ; 859F  FD CB FB 26
        DAA                      ; 85A3  27
        DEC B                    ; 85A4  05
        INC (HL)                 ; 85A5  34
        LD (DE),A                ; 85A6  12
        SLA A                    ; 85A7  CB 27
        DB $ED,$27               ; 85A9  ED 27  invalid ED opcode
        DEC B                    ; 85AB  05
        INC (HL)                 ; 85AC  34
        LD (DE),A                ; 85AD  12
        DB $DD,$27               ; 85AE  DD 27  DAA (non-standard encoding)
        DEC B                    ; 85B0  05
        INC (HL)                 ; 85B1  34
        LD (DE),A                ; 85B2  12
        SLA (IX+$05),A           ; 85B3  DD CB 05 27
        SLA (IX-$05),A           ; 85B7  DD CB FB 27
        DB $FD,$27               ; 85BB  FD 27  DAA (non-standard encoding)
        DEC B                    ; 85BD  05
        INC (HL)                 ; 85BE  34
        LD (DE),A                ; 85BF  12
        SLA (IY+$05),A           ; 85C0  FD CB 05 27
        SLA (IY-$05),A           ; 85C4  FD CB FB 27
        JR Z,$85CF               ; 85C8  28 05
        INC (HL)                 ; 85CA  34
        LD (DE),A                ; 85CB  12
        SRA B                    ; 85CC  CB 28
        DB $ED,$28               ; 85CE  ED 28  invalid ED opcode
        DEC B                    ; 85D0  05
        INC (HL)                 ; 85D1  34
        LD (DE),A                ; 85D2  12
        DB $DD,$28,$05           ; 85D3  DD 28 05  JR Z,$85DB (non-standard encoding)
        INC (HL)                 ; 85D6  34
        LD (DE),A                ; 85D7  12
        SRA (IX+$05),B           ; 85D8  DD CB 05 28
        SRA (IX-$05),B           ; 85DC  DD CB FB 28
        DB $FD,$28,$05           ; 85E0  FD 28 05  JR Z,$85E8 (non-standard encoding)
        INC (HL)                 ; 85E3  34
        LD (DE),A                ; 85E4  12
        SRA (IY+$05),B           ; 85E5  FD CB 05 28
        SRA (IY-$05),B           ; 85E9  FD CB FB 28
        ADD HL,HL                ; 85ED  29
        DEC B                    ; 85EE  05
        INC (HL)                 ; 85EF  34
        LD (DE),A                ; 85F0  12
        SRA C                    ; 85F1  CB 29
        DB $ED,$29               ; 85F3  ED 29  invalid ED opcode
        DEC B                    ; 85F5  05
        INC (HL)                 ; 85F6  34
        LD (DE),A                ; 85F7  12
        ADD IX,IX                ; 85F8  DD 29
        DEC B                    ; 85FA  05
        INC (HL)                 ; 85FB  34
        LD (DE),A                ; 85FC  12
        SRA (IX+$05),C           ; 85FD  DD CB 05 29
        SRA (IX-$05),C           ; 8601  DD CB FB 29
        ADD IY,IY                ; 8605  FD 29
        DEC B                    ; 8607  05
        INC (HL)                 ; 8608  34
        LD (DE),A                ; 8609  12
        SRA (IY+$05),C           ; 860A  FD CB 05 29
        SRA (IY-$05),C           ; 860E  FD CB FB 29
        LD HL,($3405)            ; 8612  2A 05 34
        LD (DE),A                ; 8615  12
        SRA D                    ; 8616  CB 2A
        DB $ED,$2A               ; 8618  ED 2A  invalid ED opcode
        DEC B                    ; 861A  05
        INC (HL)                 ; 861B  34
        LD (DE),A                ; 861C  12
        LD IX,($3405)            ; 861D  DD 2A 05 34
        LD (DE),A                ; 8621  12
        SRA (IX+$05),D           ; 8622  DD CB 05 2A
        SRA (IX-$05),D           ; 8626  DD CB FB 2A
        LD IY,($3405)            ; 862A  FD 2A 05 34
        LD (DE),A                ; 862E  12
        SRA (IY+$05),D           ; 862F  FD CB 05 2A
        SRA (IY-$05),D           ; 8633  FD CB FB 2A
        DEC HL                   ; 8637  2B
        DEC B                    ; 8638  05
        INC (HL)                 ; 8639  34
        LD (DE),A                ; 863A  12
        SRA E                    ; 863B  CB 2B
        DB $ED,$2B               ; 863D  ED 2B  invalid ED opcode
        DEC B                    ; 863F  05
        INC (HL)                 ; 8640  34
        LD (DE),A                ; 8641  12
        DEC IX                   ; 8642  DD 2B
        DEC B                    ; 8644  05
        INC (HL)                 ; 8645  34
        LD (DE),A                ; 8646  12
        SRA (IX+$05),E           ; 8647  DD CB 05 2B
        SRA (IX-$05),E           ; 864B  DD CB FB 2B
        DEC IY                   ; 864F  FD 2B
        DEC B                    ; 8651  05
        INC (HL)                 ; 8652  34
        LD (DE),A                ; 8653  12
        SRA (IY+$05),E           ; 8654  FD CB 05 2B
        SRA (IY-$05),E           ; 8658  FD CB FB 2B
        INC L                    ; 865C  2C
        DEC B                    ; 865D  05
        INC (HL)                 ; 865E  34
        LD (DE),A                ; 865F  12
        SRA H                    ; 8660  CB 2C
        DB $ED,$2C               ; 8662  ED 2C  invalid ED opcode
        DEC B                    ; 8664  05
        INC (HL)                 ; 8665  34
        LD (DE),A                ; 8666  12
        INC IXL                  ; 8667  DD 2C
        DEC B                    ; 8669  05
        INC (HL)                 ; 866A  34
        LD (DE),A                ; 866B  12
        SRA (IX+$05),H           ; 866C  DD CB 05 2C
        SRA (IX-$05),H           ; 8670  DD CB FB 2C
        INC IYL                  ; 8674  FD 2C
        DEC B                    ; 8676  05
        INC (HL)                 ; 8677  34
        LD (DE),A                ; 8678  12
        SRA (IY+$05),H           ; 8679  FD CB 05 2C
        SRA (IY-$05),H           ; 867D  FD CB FB 2C
        DEC L                    ; 8681  2D
        DEC B                    ; 8682  05
        INC (HL)                 ; 8683  34
        LD (DE),A                ; 8684  12
        SRA L                    ; 8685  CB 2D
        DB $ED,$2D               ; 8687  ED 2D  invalid ED opcode
        DEC B                    ; 8689  05
        INC (HL)                 ; 868A  34
        LD (DE),A                ; 868B  12
        DEC IXL                  ; 868C  DD 2D
        DEC B                    ; 868E  05
        INC (HL)                 ; 868F  34
        LD (DE),A                ; 8690  12
        SRA (IX+$05),L           ; 8691  DD CB 05 2D
        SRA (IX-$05),L           ; 8695  DD CB FB 2D
        DEC IYL                  ; 8699  FD 2D
        DEC B                    ; 869B  05
        INC (HL)                 ; 869C  34
        LD (DE),A                ; 869D  12
        SRA (IY+$05),L           ; 869E  FD CB 05 2D
        SRA (IY-$05),L           ; 86A2  FD CB FB 2D
        LD L,$05                 ; 86A6  2E 05
        INC (HL)                 ; 86A8  34
        LD (DE),A                ; 86A9  12
        SRA (HL)                 ; 86AA  CB 2E
        DB $ED,$2E               ; 86AC  ED 2E  invalid ED opcode
        DEC B                    ; 86AE  05
        INC (HL)                 ; 86AF  34
        LD (DE),A                ; 86B0  12
        LD IXL,$05               ; 86B1  DD 2E 05
        INC (HL)                 ; 86B4  34
        LD (DE),A                ; 86B5  12
        SRA (IX+$05)             ; 86B6  DD CB 05 2E
        SRA (IX-$05)             ; 86BA  DD CB FB 2E
        LD IYL,$05               ; 86BE  FD 2E 05
        INC (HL)                 ; 86C1  34
        LD (DE),A                ; 86C2  12
        SRA (IY+$05)             ; 86C3  FD CB 05 2E
        SRA (IY-$05)             ; 86C7  FD CB FB 2E
        CPL                      ; 86CB  2F
        DEC B                    ; 86CC  05
        INC (HL)                 ; 86CD  34
        LD (DE),A                ; 86CE  12
        SRA A                    ; 86CF  CB 2F
        DB $ED,$2F               ; 86D1  ED 2F  invalid ED opcode
        DEC B                    ; 86D3  05
        INC (HL)                 ; 86D4  34
        LD (DE),A                ; 86D5  12
        DB $DD,$2F               ; 86D6  DD 2F  CPL (non-standard encoding)
        DEC B                    ; 86D8  05
        INC (HL)                 ; 86D9  34
        LD (DE),A                ; 86DA  12
        SRA (IX+$05),A           ; 86DB  DD CB 05 2F
        SRA (IX-$05),A           ; 86DF  DD CB FB 2F
        DB $FD,$2F               ; 86E3  FD 2F  CPL (non-standard encoding)
        DEC B                    ; 86E5  05
        INC (HL)                 ; 86E6  34
        LD (DE),A                ; 86E7  12
        SRA (IY+$05),A           ; 86E8  FD CB 05 2F
        SRA (IY-$05),A           ; 86EC  FD CB FB 2F
        JR NC,$86F7              ; 86F0  30 05
        INC (HL)                 ; 86F2  34
        LD (DE),A                ; 86F3  12
        SLL B                    ; 86F4  CB 30
        DB $ED,$30               ; 86F6  ED 30  invalid ED opcode
        DEC B                    ; 86F8  05
        INC (HL)                 ; 86F9  34
        LD (DE),A                ; 86FA  12
        DB $DD,$30,$05           ; 86FB  DD 30 05  JR NC,$8703 (non-standard encoding)
        INC (HL)                 ; 86FE  34
        LD (DE),A                ; 86FF  12
        SLL (IX+$05),B           ; 8700  DD CB 05 30
        SLL (IX-$05),B           ; 8704  DD CB FB 30
        DB $FD,$30,$05           ; 8708  FD 30 05  JR NC,$8710 (non-standard encoding)
        INC (HL)                 ; 870B  34
        LD (DE),A                ; 870C  12
        SLL (IY+$05),B           ; 870D  FD CB 05 30
        SLL (IY-$05),B           ; 8711  FD CB FB 30
        LD SP,$3405              ; 8715  31 05 34
        LD (DE),A                ; 8718  12
        SLL C                    ; 8719  CB 31
        DB $ED,$31               ; 871B  ED 31  invalid ED opcode
        DEC B                    ; 871D  05
        INC (HL)                 ; 871E  34
        LD (DE),A                ; 871F  12
        DB $DD,$31,$05,$34       ; 8720  DD 31 05 34  LD SP,$3405 (non-standard encoding)
        LD (DE),A                ; 8724  12
        SLL (IX+$05),C           ; 8725  DD CB 05 31
        SLL (IX-$05),C           ; 8729  DD CB FB 31
        DB $FD,$31,$05,$34       ; 872D  FD 31 05 34  LD SP,$3405 (non-standard encoding)
        LD (DE),A                ; 8731  12
        SLL (IY+$05),C           ; 8732  FD CB 05 31
        SLL (IY-$05),C           ; 8736  FD CB FB 31
        LD ($3405),A             ; 873A  32 05 34
        LD (DE),A                ; 873D  12
        SLL D                    ; 873E  CB 32
        DB $ED,$32               ; 8740  ED 32  invalid ED opcode
        DEC B                    ; 8742  05
        INC (HL)                 ; 8743  34
        LD (DE),A                ; 8744  12
        DB $DD,$32,$05,$34       ; 8745  DD 32 05 34  LD ($3405),A (non-standard encoding)
        LD (DE),A                ; 8749  12
        SLL (IX+$05),D           ; 874A  DD CB 05 32
        SLL (IX-$05),D           ; 874E  DD CB FB 32
        DB $FD,$32,$05,$34       ; 8752  FD 32 05 34  LD ($3405),A (non-standard encoding)
        LD (DE),A                ; 8756  12
        SLL (IY+$05),D           ; 8757  FD CB 05 32
        SLL (IY-$05),D           ; 875B  FD CB FB 32
        INC SP                   ; 875F  33
        DEC B                    ; 8760  05
        INC (HL)                 ; 8761  34
        LD (DE),A                ; 8762  12
        SLL E                    ; 8763  CB 33
        DB $ED,$33               ; 8765  ED 33  invalid ED opcode
        DEC B                    ; 8767  05
        INC (HL)                 ; 8768  34
        LD (DE),A                ; 8769  12
        DB $DD,$33               ; 876A  DD 33  INC SP (non-standard encoding)
        DEC B                    ; 876C  05
        INC (HL)                 ; 876D  34
        LD (DE),A                ; 876E  12
        SLL (IX+$05),E           ; 876F  DD CB 05 33
        SLL (IX-$05),E           ; 8773  DD CB FB 33
        DB $FD,$33               ; 8777  FD 33  INC SP (non-standard encoding)
        DEC B                    ; 8779  05
        INC (HL)                 ; 877A  34
        LD (DE),A                ; 877B  12
        SLL (IY+$05),E           ; 877C  FD CB 05 33
        SLL (IY-$05),E           ; 8780  FD CB FB 33
        INC (HL)                 ; 8784  34
        DEC B                    ; 8785  05
        INC (HL)                 ; 8786  34
        LD (DE),A                ; 8787  12
        SLL H                    ; 8788  CB 34
        DB $ED,$34               ; 878A  ED 34  invalid ED opcode
        DEC B                    ; 878C  05
        INC (HL)                 ; 878D  34
        LD (DE),A                ; 878E  12
        INC (IX+$05)             ; 878F  DD 34 05
        INC (HL)                 ; 8792  34
        LD (DE),A                ; 8793  12
        SLL (IX+$05),H           ; 8794  DD CB 05 34
        SLL (IX-$05),H           ; 8798  DD CB FB 34
        INC (IY+$05)             ; 879C  FD 34 05
        INC (HL)                 ; 879F  34
        LD (DE),A                ; 87A0  12
        SLL (IY+$05),H           ; 87A1  FD CB 05 34
        SLL (IY-$05),H           ; 87A5  FD CB FB 34
        DEC (HL)                 ; 87A9  35
        DEC B                    ; 87AA  05
        INC (HL)                 ; 87AB  34
        LD (DE),A                ; 87AC  12
        SLL L                    ; 87AD  CB 35
        DB $ED,$35               ; 87AF  ED 35  invalid ED opcode
        DEC B                    ; 87B1  05
        INC (HL)                 ; 87B2  34
        LD (DE),A                ; 87B3  12
        DEC (IX+$05)             ; 87B4  DD 35 05
        INC (HL)                 ; 87B7  34
        LD (DE),A                ; 87B8  12
        SLL (IX+$05),L           ; 87B9  DD CB 05 35
        SLL (IX-$05),L           ; 87BD  DD CB FB 35
        DEC (IY+$05)             ; 87C1  FD 35 05
        INC (HL)                 ; 87C4  34
        LD (DE),A                ; 87C5  12
        SLL (IY+$05),L           ; 87C6  FD CB 05 35
        SLL (IY-$05),L           ; 87CA  FD CB FB 35
        LD (HL),$05              ; 87CE  36 05
        INC (HL)                 ; 87D0  34
        LD (DE),A                ; 87D1  12
        SLL (HL)                 ; 87D2  CB 36
        DB $ED,$36               ; 87D4  ED 36  invalid ED opcode
        DEC B                    ; 87D6  05
        INC (HL)                 ; 87D7  34
        LD (DE),A                ; 87D8  12
        LD (IX+$05),$34          ; 87D9  DD 36 05 34
        LD (DE),A                ; 87DD  12
        SLL (IX+$05)             ; 87DE  DD CB 05 36
        SLL (IX-$05)             ; 87E2  DD CB FB 36
        LD (IY+$05),$34          ; 87E6  FD 36 05 34
        LD (DE),A                ; 87EA  12
        SLL (IY+$05)             ; 87EB  FD CB 05 36
        SLL (IY-$05)             ; 87EF  FD CB FB 36
        SCF                      ; 87F3  37
        DEC B                    ; 87F4  05
        INC (HL)                 ; 87F5  34
        LD (DE),A                ; 87F6  12
        SLL A                    ; 87F7  CB 37
        DB $ED,$37               ; 87F9  ED 37  invalid ED opcode
        DEC B                    ; 87FB  05
        INC (HL)                 ; 87FC  34
        LD (DE),A                ; 87FD  12
        DB $DD,$37               ; 87FE  DD 37  SCF (non-standard encoding)
        DEC B                    ; 8800  05
        INC (HL)                 ; 8801  34
        LD (DE),A                ; 8802  12
        SLL (IX+$05),A           ; 8803  DD CB 05 37
        SLL (IX-$05),A           ; 8807  DD CB FB 37
        DB $FD,$37               ; 880B  FD 37  SCF (non-standard encoding)
        DEC B                    ; 880D  05
        INC (HL)                 ; 880E  34
        LD (DE),A                ; 880F  12
        SLL (IY+$05),A           ; 8810  FD CB 05 37
        SLL (IY-$05),A           ; 8814  FD CB FB 37
        JR C,$881F               ; 8818  38 05
        INC (HL)                 ; 881A  34
        LD (DE),A                ; 881B  12
        SRL B                    ; 881C  CB 38
        DB $ED,$38               ; 881E  ED 38  invalid ED opcode
        DEC B                    ; 8820  05
        INC (HL)                 ; 8821  34
        LD (DE),A                ; 8822  12
        DB $DD,$38,$05           ; 8823  DD 38 05  JR C,$882B (non-standard encoding)
        INC (HL)                 ; 8826  34
        LD (DE),A                ; 8827  12
        SRL (IX+$05),B           ; 8828  DD CB 05 38
        SRL (IX-$05),B           ; 882C  DD CB FB 38
        DB $FD,$38,$05           ; 8830  FD 38 05  JR C,$8838 (non-standard encoding)
        INC (HL)                 ; 8833  34
        LD (DE),A                ; 8834  12
        SRL (IY+$05),B           ; 8835  FD CB 05 38
        SRL (IY-$05),B           ; 8839  FD CB FB 38
        ADD HL,SP                ; 883D  39
        DEC B                    ; 883E  05
        INC (HL)                 ; 883F  34
        LD (DE),A                ; 8840  12
        SRL C                    ; 8841  CB 39
        DB $ED,$39               ; 8843  ED 39  invalid ED opcode
        DEC B                    ; 8845  05
        INC (HL)                 ; 8846  34
        LD (DE),A                ; 8847  12
        ADD IX,SP                ; 8848  DD 39
        DEC B                    ; 884A  05
        INC (HL)                 ; 884B  34
        LD (DE),A                ; 884C  12
        SRL (IX+$05),C           ; 884D  DD CB 05 39
        SRL (IX-$05),C           ; 8851  DD CB FB 39
        ADD IY,SP                ; 8855  FD 39
        DEC B                    ; 8857  05
        INC (HL)                 ; 8858  34
        LD (DE),A                ; 8859  12
        SRL (IY+$05),C           ; 885A  FD CB 05 39
        SRL (IY-$05),C           ; 885E  FD CB FB 39
        LD A,($3405)             ; 8862  3A 05 34
        LD (DE),A                ; 8865  12
        SRL D                    ; 8866  CB 3A
        DB $ED,$3A               ; 8868  ED 3A  invalid ED opcode
        DEC B                    ; 886A  05
        INC (HL)                 ; 886B  34
        LD (DE),A                ; 886C  12
        DB $DD,$3A,$05,$34       ; 886D  DD 3A 05 34  LD A,($3405) (non-standard encoding)
        LD (DE),A                ; 8871  12
        SRL (IX+$05),D           ; 8872  DD CB 05 3A
        SRL (IX-$05),D           ; 8876  DD CB FB 3A
        DB $FD,$3A,$05,$34       ; 887A  FD 3A 05 34  LD A,($3405) (non-standard encoding)
        LD (DE),A                ; 887E  12
        SRL (IY+$05),D           ; 887F  FD CB 05 3A
        SRL (IY-$05),D           ; 8883  FD CB FB 3A
        DEC SP                   ; 8887  3B
        DEC B                    ; 8888  05
        INC (HL)                 ; 8889  34
        LD (DE),A                ; 888A  12
        SRL E                    ; 888B  CB 3B
        DB $ED,$3B               ; 888D  ED 3B  invalid ED opcode
        DEC B                    ; 888F  05
        INC (HL)                 ; 8890  34
        LD (DE),A                ; 8891  12
        DB $DD,$3B               ; 8892  DD 3B  DEC SP (non-standard encoding)
        DEC B                    ; 8894  05
        INC (HL)                 ; 8895  34
        LD (DE),A                ; 8896  12
        SRL (IX+$05),E           ; 8897  DD CB 05 3B
        SRL (IX-$05),E           ; 889B  DD CB FB 3B
        DB $FD,$3B               ; 889F  FD 3B  DEC SP (non-standard encoding)
        DEC B                    ; 88A1  05
        INC (HL)                 ; 88A2  34
        LD (DE),A                ; 88A3  12
        SRL (IY+$05),E           ; 88A4  FD CB 05 3B
        SRL (IY-$05),E           ; 88A8  FD CB FB 3B
        INC A                    ; 88AC  3C
        DEC B                    ; 88AD  05
        INC (HL)                 ; 88AE  34
        LD (DE),A                ; 88AF  12
        SRL H                    ; 88B0  CB 3C
        DB $ED,$3C               ; 88B2  ED 3C  invalid ED opcode
        DEC B                    ; 88B4  05
        INC (HL)                 ; 88B5  34
        LD (DE),A                ; 88B6  12
        DB $DD,$3C               ; 88B7  DD 3C  INC A (non-standard encoding)
        DEC B                    ; 88B9  05
        INC (HL)                 ; 88BA  34
        LD (DE),A                ; 88BB  12
        SRL (IX+$05),H           ; 88BC  DD CB 05 3C
        SRL (IX-$05),H           ; 88C0  DD CB FB 3C
        DB $FD,$3C               ; 88C4  FD 3C  INC A (non-standard encoding)
        DEC B                    ; 88C6  05
        INC (HL)                 ; 88C7  34
        LD (DE),A                ; 88C8  12
        SRL (IY+$05),H           ; 88C9  FD CB 05 3C
        SRL (IY-$05),H           ; 88CD  FD CB FB 3C
        DEC A                    ; 88D1  3D
        DEC B                    ; 88D2  05
        INC (HL)                 ; 88D3  34
        LD (DE),A                ; 88D4  12
        SRL L                    ; 88D5  CB 3D
        DB $ED,$3D               ; 88D7  ED 3D  invalid ED opcode
        DEC B                    ; 88D9  05
        INC (HL)                 ; 88DA  34
        LD (DE),A                ; 88DB  12
        DB $DD,$3D               ; 88DC  DD 3D  DEC A (non-standard encoding)
        DEC B                    ; 88DE  05
        INC (HL)                 ; 88DF  34
        LD (DE),A                ; 88E0  12
        SRL (IX+$05),L           ; 88E1  DD CB 05 3D
        SRL (IX-$05),L           ; 88E5  DD CB FB 3D
        DB $FD,$3D               ; 88E9  FD 3D  DEC A (non-standard encoding)
        DEC B                    ; 88EB  05
        INC (HL)                 ; 88EC  34
        LD (DE),A                ; 88ED  12
        SRL (IY+$05),L           ; 88EE  FD CB 05 3D
        SRL (IY-$05),L           ; 88F2  FD CB FB 3D
        LD A,$05                 ; 88F6  3E 05
        INC (HL)                 ; 88F8  34
        LD (DE),A                ; 88F9  12
        SRL (HL)                 ; 88FA  CB 3E
        DB $ED,$3E               ; 88FC  ED 3E  invalid ED opcode
        DEC B                    ; 88FE  05
        INC (HL)                 ; 88FF  34
        LD (DE),A                ; 8900  12
        DB $DD,$3E,$05           ; 8901  DD 3E 05  LD A,$05 (non-standard encoding)
        INC (HL)                 ; 8904  34
        LD (DE),A                ; 8905  12
        SRL (IX+$05)             ; 8906  DD CB 05 3E
        SRL (IX-$05)             ; 890A  DD CB FB 3E
        DB $FD,$3E,$05           ; 890E  FD 3E 05  LD A,$05 (non-standard encoding)
        INC (HL)                 ; 8911  34
        LD (DE),A                ; 8912  12
        SRL (IY+$05)             ; 8913  FD CB 05 3E
        SRL (IY-$05)             ; 8917  FD CB FB 3E
        CCF                      ; 891B  3F
        DEC B                    ; 891C  05
        INC (HL)                 ; 891D  34
        LD (DE),A                ; 891E  12
        SRL A                    ; 891F  CB 3F
        DB $ED,$3F               ; 8921  ED 3F  invalid ED opcode
        DEC B                    ; 8923  05
        INC (HL)                 ; 8924  34
        LD (DE),A                ; 8925  12
        DB $DD,$3F               ; 8926  DD 3F  CCF (non-standard encoding)
        DEC B                    ; 8928  05
        INC (HL)                 ; 8929  34
        LD (DE),A                ; 892A  12
        SRL (IX+$05),A           ; 892B  DD CB 05 3F
        SRL (IX-$05),A           ; 892F  DD CB FB 3F
        DB $FD,$3F               ; 8933  FD 3F  CCF (non-standard encoding)
        DEC B                    ; 8935  05
        INC (HL)                 ; 8936  34
        LD (DE),A                ; 8937  12
        SRL (IY+$05),A           ; 8938  FD CB 05 3F
        SRL (IY-$05),A           ; 893C  FD CB FB 3F
        LD B,B                   ; 8940  40
        DEC B                    ; 8941  05
        INC (HL)                 ; 8942  34
        LD (DE),A                ; 8943  12
        BIT 0,B                  ; 8944  CB 40
        IN B,(C)                 ; 8946  ED 40
        DEC B                    ; 8948  05
        INC (HL)                 ; 8949  34
        LD (DE),A                ; 894A  12
        DB $DD,$40               ; 894B  DD 40  LD B,B (non-standard encoding)
        DEC B                    ; 894D  05
        INC (HL)                 ; 894E  34
        LD (DE),A                ; 894F  12
        DB $DD,$CB,$05,$40       ; 8950  DD CB 05 40  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$40       ; 8954  DD CB FB 40  BIT 0,(IX-$05) (non-standard encoding)
        DB $FD,$40               ; 8958  FD 40  LD B,B (non-standard encoding)
        DEC B                    ; 895A  05
        INC (HL)                 ; 895B  34
        LD (DE),A                ; 895C  12
        DB $FD,$CB,$05,$40       ; 895D  FD CB 05 40  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$40       ; 8961  FD CB FB 40  BIT 0,(IY-$05) (non-standard encoding)
        LD B,C                   ; 8965  41
        DEC B                    ; 8966  05
        INC (HL)                 ; 8967  34
        LD (DE),A                ; 8968  12
        BIT 0,C                  ; 8969  CB 41
        OUT (C),B                ; 896B  ED 41
        DEC B                    ; 896D  05
        INC (HL)                 ; 896E  34
        LD (DE),A                ; 896F  12
        DB $DD,$41               ; 8970  DD 41  LD B,C (non-standard encoding)
        DEC B                    ; 8972  05
        INC (HL)                 ; 8973  34
        LD (DE),A                ; 8974  12
        DB $DD,$CB,$05,$41       ; 8975  DD CB 05 41  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$41       ; 8979  DD CB FB 41  BIT 0,(IX-$05) (non-standard encoding)
        DB $FD,$41               ; 897D  FD 41  LD B,C (non-standard encoding)
        DEC B                    ; 897F  05
        INC (HL)                 ; 8980  34
        LD (DE),A                ; 8981  12
        DB $FD,$CB,$05,$41       ; 8982  FD CB 05 41  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$41       ; 8986  FD CB FB 41  BIT 0,(IY-$05) (non-standard encoding)
        LD B,D                   ; 898A  42
        DEC B                    ; 898B  05
        INC (HL)                 ; 898C  34
        LD (DE),A                ; 898D  12
        BIT 0,D                  ; 898E  CB 42
        SBC HL,BC                ; 8990  ED 42
        DEC B                    ; 8992  05
        INC (HL)                 ; 8993  34
        LD (DE),A                ; 8994  12
        DB $DD,$42               ; 8995  DD 42  LD B,D (non-standard encoding)
        DEC B                    ; 8997  05
        INC (HL)                 ; 8998  34
        LD (DE),A                ; 8999  12
        DB $DD,$CB,$05,$42       ; 899A  DD CB 05 42  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$42       ; 899E  DD CB FB 42  BIT 0,(IX-$05) (non-standard encoding)
        DB $FD,$42               ; 89A2  FD 42  LD B,D (non-standard encoding)
        DEC B                    ; 89A4  05
        INC (HL)                 ; 89A5  34
        LD (DE),A                ; 89A6  12
        DB $FD,$CB,$05,$42       ; 89A7  FD CB 05 42  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$42       ; 89AB  FD CB FB 42  BIT 0,(IY-$05) (non-standard encoding)
        LD B,E                   ; 89AF  43
        DEC B                    ; 89B0  05
        INC (HL)                 ; 89B1  34
        LD (DE),A                ; 89B2  12
        BIT 0,E                  ; 89B3  CB 43
        LD ($3405),BC            ; 89B5  ED 43 05 34
        LD (DE),A                ; 89B9  12
        DB $DD,$43               ; 89BA  DD 43  LD B,E (non-standard encoding)
        DEC B                    ; 89BC  05
        INC (HL)                 ; 89BD  34
        LD (DE),A                ; 89BE  12
        DB $DD,$CB,$05,$43       ; 89BF  DD CB 05 43  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$43       ; 89C3  DD CB FB 43  BIT 0,(IX-$05) (non-standard encoding)
        DB $FD,$43               ; 89C7  FD 43  LD B,E (non-standard encoding)
        DEC B                    ; 89C9  05
        INC (HL)                 ; 89CA  34
        LD (DE),A                ; 89CB  12
        DB $FD,$CB,$05,$43       ; 89CC  FD CB 05 43  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$43       ; 89D0  FD CB FB 43  BIT 0,(IY-$05) (non-standard encoding)
        LD B,H                   ; 89D4  44
        DEC B                    ; 89D5  05
        INC (HL)                 ; 89D6  34
        LD (DE),A                ; 89D7  12
        BIT 0,H                  ; 89D8  CB 44
        NEG                      ; 89DA  ED 44
        DEC B                    ; 89DC  05
        INC (HL)                 ; 89DD  34
        LD (DE),A                ; 89DE  12
        LD B,IXH                 ; 89DF  DD 44
        DEC B                    ; 89E1  05
        INC (HL)                 ; 89E2  34
        LD (DE),A                ; 89E3  12
        DB $DD,$CB,$05,$44       ; 89E4  DD CB 05 44  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$44       ; 89E8  DD CB FB 44  BIT 0,(IX-$05) (non-standard encoding)
        LD B,IYH                 ; 89EC  FD 44
        DEC B                    ; 89EE  05
        INC (HL)                 ; 89EF  34
        LD (DE),A                ; 89F0  12
        DB $FD,$CB,$05,$44       ; 89F1  FD CB 05 44  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$44       ; 89F5  FD CB FB 44  BIT 0,(IY-$05) (non-standard encoding)
        LD B,L                   ; 89F9  45
        DEC B                    ; 89FA  05
        INC (HL)                 ; 89FB  34
        LD (DE),A                ; 89FC  12
        BIT 0,L                  ; 89FD  CB 45
        RETN                     ; 89FF  ED 45
        DEC B                    ; 8A01  05
        INC (HL)                 ; 8A02  34
        LD (DE),A                ; 8A03  12
        LD B,IXL                 ; 8A04  DD 45
        DEC B                    ; 8A06  05
        INC (HL)                 ; 8A07  34
        LD (DE),A                ; 8A08  12
        DB $DD,$CB,$05,$45       ; 8A09  DD CB 05 45  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$45       ; 8A0D  DD CB FB 45  BIT 0,(IX-$05) (non-standard encoding)
        LD B,IYL                 ; 8A11  FD 45
        DEC B                    ; 8A13  05
        INC (HL)                 ; 8A14  34
        LD (DE),A                ; 8A15  12
        DB $FD,$CB,$05,$45       ; 8A16  FD CB 05 45  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$45       ; 8A1A  FD CB FB 45  BIT 0,(IY-$05) (non-standard encoding)
        LD B,(HL)                ; 8A1E  46
        DEC B                    ; 8A1F  05
        INC (HL)                 ; 8A20  34
        LD (DE),A                ; 8A21  12
        BIT 0,(HL)               ; 8A22  CB 46
        IM 0                     ; 8A24  ED 46
        DEC B                    ; 8A26  05
        INC (HL)                 ; 8A27  34
        LD (DE),A                ; 8A28  12
        LD B,(IX+$05)            ; 8A29  DD 46 05
        INC (HL)                 ; 8A2C  34
        LD (DE),A                ; 8A2D  12
        BIT 0,(IX+$05)           ; 8A2E  DD CB 05 46
        BIT 0,(IX-$05)           ; 8A32  DD CB FB 46
        LD B,(IY+$05)            ; 8A36  FD 46 05
        INC (HL)                 ; 8A39  34
        LD (DE),A                ; 8A3A  12
        BIT 0,(IY+$05)           ; 8A3B  FD CB 05 46
        BIT 0,(IY-$05)           ; 8A3F  FD CB FB 46
        LD B,A                   ; 8A43  47
        DEC B                    ; 8A44  05
        INC (HL)                 ; 8A45  34
        LD (DE),A                ; 8A46  12
        BIT 0,A                  ; 8A47  CB 47
        LD I,A                   ; 8A49  ED 47
        DEC B                    ; 8A4B  05
        INC (HL)                 ; 8A4C  34
        LD (DE),A                ; 8A4D  12
        DB $DD,$47               ; 8A4E  DD 47  LD B,A (non-standard encoding)
        DEC B                    ; 8A50  05
        INC (HL)                 ; 8A51  34
        LD (DE),A                ; 8A52  12
        DB $DD,$CB,$05,$47       ; 8A53  DD CB 05 47  BIT 0,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$47       ; 8A57  DD CB FB 47  BIT 0,(IX-$05) (non-standard encoding)
        DB $FD,$47               ; 8A5B  FD 47  LD B,A (non-standard encoding)
        DEC B                    ; 8A5D  05
        INC (HL)                 ; 8A5E  34
        LD (DE),A                ; 8A5F  12
        DB $FD,$CB,$05,$47       ; 8A60  FD CB 05 47  BIT 0,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$47       ; 8A64  FD CB FB 47  BIT 0,(IY-$05) (non-standard encoding)
        LD C,B                   ; 8A68  48
        DEC B                    ; 8A69  05
        INC (HL)                 ; 8A6A  34
        LD (DE),A                ; 8A6B  12
        BIT 1,B                  ; 8A6C  CB 48
        IN C,(C)                 ; 8A6E  ED 48
        DEC B                    ; 8A70  05
        INC (HL)                 ; 8A71  34
        LD (DE),A                ; 8A72  12
        DB $DD,$48               ; 8A73  DD 48  LD C,B (non-standard encoding)
        DEC B                    ; 8A75  05
        INC (HL)                 ; 8A76  34
        LD (DE),A                ; 8A77  12
        DB $DD,$CB,$05,$48       ; 8A78  DD CB 05 48  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$48       ; 8A7C  DD CB FB 48  BIT 1,(IX-$05) (non-standard encoding)
        DB $FD,$48               ; 8A80  FD 48  LD C,B (non-standard encoding)
        DEC B                    ; 8A82  05
        INC (HL)                 ; 8A83  34
        LD (DE),A                ; 8A84  12
        DB $FD,$CB,$05,$48       ; 8A85  FD CB 05 48  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$48       ; 8A89  FD CB FB 48  BIT 1,(IY-$05) (non-standard encoding)
        LD C,C                   ; 8A8D  49
        DEC B                    ; 8A8E  05
        INC (HL)                 ; 8A8F  34
        LD (DE),A                ; 8A90  12
        BIT 1,C                  ; 8A91  CB 49
        OUT (C),C                ; 8A93  ED 49
        DEC B                    ; 8A95  05
        INC (HL)                 ; 8A96  34
        LD (DE),A                ; 8A97  12
        DB $DD,$49               ; 8A98  DD 49  LD C,C (non-standard encoding)
        DEC B                    ; 8A9A  05
        INC (HL)                 ; 8A9B  34
        LD (DE),A                ; 8A9C  12
        DB $DD,$CB,$05,$49       ; 8A9D  DD CB 05 49  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$49       ; 8AA1  DD CB FB 49  BIT 1,(IX-$05) (non-standard encoding)
        DB $FD,$49               ; 8AA5  FD 49  LD C,C (non-standard encoding)
        DEC B                    ; 8AA7  05
        INC (HL)                 ; 8AA8  34
        LD (DE),A                ; 8AA9  12
        DB $FD,$CB,$05,$49       ; 8AAA  FD CB 05 49  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$49       ; 8AAE  FD CB FB 49  BIT 1,(IY-$05) (non-standard encoding)
        LD C,D                   ; 8AB2  4A
        DEC B                    ; 8AB3  05
        INC (HL)                 ; 8AB4  34
        LD (DE),A                ; 8AB5  12
        BIT 1,D                  ; 8AB6  CB 4A
        ADC HL,BC                ; 8AB8  ED 4A
        DEC B                    ; 8ABA  05
        INC (HL)                 ; 8ABB  34
        LD (DE),A                ; 8ABC  12
        DB $DD,$4A               ; 8ABD  DD 4A  LD C,D (non-standard encoding)
        DEC B                    ; 8ABF  05
        INC (HL)                 ; 8AC0  34
        LD (DE),A                ; 8AC1  12
        DB $DD,$CB,$05,$4A       ; 8AC2  DD CB 05 4A  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$4A       ; 8AC6  DD CB FB 4A  BIT 1,(IX-$05) (non-standard encoding)
        DB $FD,$4A               ; 8ACA  FD 4A  LD C,D (non-standard encoding)
        DEC B                    ; 8ACC  05
        INC (HL)                 ; 8ACD  34
        LD (DE),A                ; 8ACE  12
        DB $FD,$CB,$05,$4A       ; 8ACF  FD CB 05 4A  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$4A       ; 8AD3  FD CB FB 4A  BIT 1,(IY-$05) (non-standard encoding)
        LD C,E                   ; 8AD7  4B
        DEC B                    ; 8AD8  05
        INC (HL)                 ; 8AD9  34
        LD (DE),A                ; 8ADA  12
        BIT 1,E                  ; 8ADB  CB 4B
        LD BC,($3405)            ; 8ADD  ED 4B 05 34
        LD (DE),A                ; 8AE1  12
        DB $DD,$4B               ; 8AE2  DD 4B  LD C,E (non-standard encoding)
        DEC B                    ; 8AE4  05
        INC (HL)                 ; 8AE5  34
        LD (DE),A                ; 8AE6  12
        DB $DD,$CB,$05,$4B       ; 8AE7  DD CB 05 4B  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$4B       ; 8AEB  DD CB FB 4B  BIT 1,(IX-$05) (non-standard encoding)
        DB $FD,$4B               ; 8AEF  FD 4B  LD C,E (non-standard encoding)
        DEC B                    ; 8AF1  05
        INC (HL)                 ; 8AF2  34
        LD (DE),A                ; 8AF3  12
        DB $FD,$CB,$05,$4B       ; 8AF4  FD CB 05 4B  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$4B       ; 8AF8  FD CB FB 4B  BIT 1,(IY-$05) (non-standard encoding)
        LD C,H                   ; 8AFC  4C
        DEC B                    ; 8AFD  05
        INC (HL)                 ; 8AFE  34
        LD (DE),A                ; 8AFF  12
        BIT 1,H                  ; 8B00  CB 4C
        DB $ED,$4C               ; 8B02  ED 4C  NEG (non-standard encoding)
        DEC B                    ; 8B04  05
        INC (HL)                 ; 8B05  34
        LD (DE),A                ; 8B06  12
        LD C,IXH                 ; 8B07  DD 4C
        DEC B                    ; 8B09  05
        INC (HL)                 ; 8B0A  34
        LD (DE),A                ; 8B0B  12
        DB $DD,$CB,$05,$4C       ; 8B0C  DD CB 05 4C  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$4C       ; 8B10  DD CB FB 4C  BIT 1,(IX-$05) (non-standard encoding)
        LD C,IYH                 ; 8B14  FD 4C
        DEC B                    ; 8B16  05
        INC (HL)                 ; 8B17  34
        LD (DE),A                ; 8B18  12
        DB $FD,$CB,$05,$4C       ; 8B19  FD CB 05 4C  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$4C       ; 8B1D  FD CB FB 4C  BIT 1,(IY-$05) (non-standard encoding)
        LD C,L                   ; 8B21  4D
        DEC B                    ; 8B22  05
        INC (HL)                 ; 8B23  34
        LD (DE),A                ; 8B24  12
        BIT 1,L                  ; 8B25  CB 4D
        RETI                     ; 8B27  ED 4D
        DEC B                    ; 8B29  05
        INC (HL)                 ; 8B2A  34
        LD (DE),A                ; 8B2B  12
        LD C,IXL                 ; 8B2C  DD 4D
        DEC B                    ; 8B2E  05
        INC (HL)                 ; 8B2F  34
        LD (DE),A                ; 8B30  12
        DB $DD,$CB,$05,$4D       ; 8B31  DD CB 05 4D  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$4D       ; 8B35  DD CB FB 4D  BIT 1,(IX-$05) (non-standard encoding)
        LD C,IYL                 ; 8B39  FD 4D
        DEC B                    ; 8B3B  05
        INC (HL)                 ; 8B3C  34
        LD (DE),A                ; 8B3D  12
        DB $FD,$CB,$05,$4D       ; 8B3E  FD CB 05 4D  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$4D       ; 8B42  FD CB FB 4D  BIT 1,(IY-$05) (non-standard encoding)
        LD C,(HL)                ; 8B46  4E
        DEC B                    ; 8B47  05
        INC (HL)                 ; 8B48  34
        LD (DE),A                ; 8B49  12
        BIT 1,(HL)               ; 8B4A  CB 4E
        DB $ED,$4E               ; 8B4C  ED 4E  IM 0/1 (non-standard encoding)
        DEC B                    ; 8B4E  05
        INC (HL)                 ; 8B4F  34
        LD (DE),A                ; 8B50  12
        LD C,(IX+$05)            ; 8B51  DD 4E 05
        INC (HL)                 ; 8B54  34
        LD (DE),A                ; 8B55  12
        BIT 1,(IX+$05)           ; 8B56  DD CB 05 4E
        BIT 1,(IX-$05)           ; 8B5A  DD CB FB 4E
        LD C,(IY+$05)            ; 8B5E  FD 4E 05
        INC (HL)                 ; 8B61  34
        LD (DE),A                ; 8B62  12
        BIT 1,(IY+$05)           ; 8B63  FD CB 05 4E
        BIT 1,(IY-$05)           ; 8B67  FD CB FB 4E
        LD C,A                   ; 8B6B  4F
        DEC B                    ; 8B6C  05
        INC (HL)                 ; 8B6D  34
        LD (DE),A                ; 8B6E  12
        BIT 1,A                  ; 8B6F  CB 4F
        LD R,A                   ; 8B71  ED 4F
        DEC B                    ; 8B73  05
        INC (HL)                 ; 8B74  34
        LD (DE),A                ; 8B75  12
        DB $DD,$4F               ; 8B76  DD 4F  LD C,A (non-standard encoding)
        DEC B                    ; 8B78  05
        INC (HL)                 ; 8B79  34
        LD (DE),A                ; 8B7A  12
        DB $DD,$CB,$05,$4F       ; 8B7B  DD CB 05 4F  BIT 1,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$4F       ; 8B7F  DD CB FB 4F  BIT 1,(IX-$05) (non-standard encoding)
        DB $FD,$4F               ; 8B83  FD 4F  LD C,A (non-standard encoding)
        DEC B                    ; 8B85  05
        INC (HL)                 ; 8B86  34
        LD (DE),A                ; 8B87  12
        DB $FD,$CB,$05,$4F       ; 8B88  FD CB 05 4F  BIT 1,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$4F       ; 8B8C  FD CB FB 4F  BIT 1,(IY-$05) (non-standard encoding)
        LD D,B                   ; 8B90  50
        DEC B                    ; 8B91  05
        INC (HL)                 ; 8B92  34
        LD (DE),A                ; 8B93  12
        BIT 2,B                  ; 8B94  CB 50
        IN D,(C)                 ; 8B96  ED 50
        DEC B                    ; 8B98  05
        INC (HL)                 ; 8B99  34
        LD (DE),A                ; 8B9A  12
        DB $DD,$50               ; 8B9B  DD 50  LD D,B (non-standard encoding)
        DEC B                    ; 8B9D  05
        INC (HL)                 ; 8B9E  34
        LD (DE),A                ; 8B9F  12
        DB $DD,$CB,$05,$50       ; 8BA0  DD CB 05 50  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$50       ; 8BA4  DD CB FB 50  BIT 2,(IX-$05) (non-standard encoding)
        DB $FD,$50               ; 8BA8  FD 50  LD D,B (non-standard encoding)
        DEC B                    ; 8BAA  05
        INC (HL)                 ; 8BAB  34
        LD (DE),A                ; 8BAC  12
        DB $FD,$CB,$05,$50       ; 8BAD  FD CB 05 50  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$50       ; 8BB1  FD CB FB 50  BIT 2,(IY-$05) (non-standard encoding)
        LD D,C                   ; 8BB5  51
        DEC B                    ; 8BB6  05
        INC (HL)                 ; 8BB7  34
        LD (DE),A                ; 8BB8  12
        BIT 2,C                  ; 8BB9  CB 51
        OUT (C),D                ; 8BBB  ED 51
        DEC B                    ; 8BBD  05
        INC (HL)                 ; 8BBE  34
        LD (DE),A                ; 8BBF  12
        DB $DD,$51               ; 8BC0  DD 51  LD D,C (non-standard encoding)
        DEC B                    ; 8BC2  05
        INC (HL)                 ; 8BC3  34
        LD (DE),A                ; 8BC4  12
        DB $DD,$CB,$05,$51       ; 8BC5  DD CB 05 51  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$51       ; 8BC9  DD CB FB 51  BIT 2,(IX-$05) (non-standard encoding)
        DB $FD,$51               ; 8BCD  FD 51  LD D,C (non-standard encoding)
        DEC B                    ; 8BCF  05
        INC (HL)                 ; 8BD0  34
        LD (DE),A                ; 8BD1  12
        DB $FD,$CB,$05,$51       ; 8BD2  FD CB 05 51  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$51       ; 8BD6  FD CB FB 51  BIT 2,(IY-$05) (non-standard encoding)
        LD D,D                   ; 8BDA  52
        DEC B                    ; 8BDB  05
        INC (HL)                 ; 8BDC  34
        LD (DE),A                ; 8BDD  12
        BIT 2,D                  ; 8BDE  CB 52
        SBC HL,DE                ; 8BE0  ED 52
        DEC B                    ; 8BE2  05
        INC (HL)                 ; 8BE3  34
        LD (DE),A                ; 8BE4  12
        DB $DD,$52               ; 8BE5  DD 52  LD D,D (non-standard encoding)
        DEC B                    ; 8BE7  05
        INC (HL)                 ; 8BE8  34
        LD (DE),A                ; 8BE9  12
        DB $DD,$CB,$05,$52       ; 8BEA  DD CB 05 52  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$52       ; 8BEE  DD CB FB 52  BIT 2,(IX-$05) (non-standard encoding)
        DB $FD,$52               ; 8BF2  FD 52  LD D,D (non-standard encoding)
        DEC B                    ; 8BF4  05
        INC (HL)                 ; 8BF5  34
        LD (DE),A                ; 8BF6  12
        DB $FD,$CB,$05,$52       ; 8BF7  FD CB 05 52  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$52       ; 8BFB  FD CB FB 52  BIT 2,(IY-$05) (non-standard encoding)
        LD D,E                   ; 8BFF  53
        DEC B                    ; 8C00  05
        INC (HL)                 ; 8C01  34
        LD (DE),A                ; 8C02  12
        BIT 2,E                  ; 8C03  CB 53
        LD ($3405),DE            ; 8C05  ED 53 05 34
        LD (DE),A                ; 8C09  12
        DB $DD,$53               ; 8C0A  DD 53  LD D,E (non-standard encoding)
        DEC B                    ; 8C0C  05
        INC (HL)                 ; 8C0D  34
        LD (DE),A                ; 8C0E  12
        DB $DD,$CB,$05,$53       ; 8C0F  DD CB 05 53  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$53       ; 8C13  DD CB FB 53  BIT 2,(IX-$05) (non-standard encoding)
        DB $FD,$53               ; 8C17  FD 53  LD D,E (non-standard encoding)
        DEC B                    ; 8C19  05
        INC (HL)                 ; 8C1A  34
        LD (DE),A                ; 8C1B  12
        DB $FD,$CB,$05,$53       ; 8C1C  FD CB 05 53  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$53       ; 8C20  FD CB FB 53  BIT 2,(IY-$05) (non-standard encoding)
        LD D,H                   ; 8C24  54
        DEC B                    ; 8C25  05
        INC (HL)                 ; 8C26  34
        LD (DE),A                ; 8C27  12
        BIT 2,H                  ; 8C28  CB 54
        DB $ED,$54               ; 8C2A  ED 54  NEG (non-standard encoding)
        DEC B                    ; 8C2C  05
        INC (HL)                 ; 8C2D  34
        LD (DE),A                ; 8C2E  12
        LD D,IXH                 ; 8C2F  DD 54
        DEC B                    ; 8C31  05
        INC (HL)                 ; 8C32  34
        LD (DE),A                ; 8C33  12
        DB $DD,$CB,$05,$54       ; 8C34  DD CB 05 54  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$54       ; 8C38  DD CB FB 54  BIT 2,(IX-$05) (non-standard encoding)
        LD D,IYH                 ; 8C3C  FD 54
        DEC B                    ; 8C3E  05
        INC (HL)                 ; 8C3F  34
        LD (DE),A                ; 8C40  12
        DB $FD,$CB,$05,$54       ; 8C41  FD CB 05 54  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$54       ; 8C45  FD CB FB 54  BIT 2,(IY-$05) (non-standard encoding)
        LD D,L                   ; 8C49  55
        DEC B                    ; 8C4A  05
        INC (HL)                 ; 8C4B  34
        LD (DE),A                ; 8C4C  12
        BIT 2,L                  ; 8C4D  CB 55
        DB $ED,$55               ; 8C4F  ED 55  RETN (non-standard encoding)
        DEC B                    ; 8C51  05
        INC (HL)                 ; 8C52  34
        LD (DE),A                ; 8C53  12
        LD D,IXL                 ; 8C54  DD 55
        DEC B                    ; 8C56  05
        INC (HL)                 ; 8C57  34
        LD (DE),A                ; 8C58  12
        DB $DD,$CB,$05,$55       ; 8C59  DD CB 05 55  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$55       ; 8C5D  DD CB FB 55  BIT 2,(IX-$05) (non-standard encoding)
        LD D,IYL                 ; 8C61  FD 55
        DEC B                    ; 8C63  05
        INC (HL)                 ; 8C64  34
        LD (DE),A                ; 8C65  12
        DB $FD,$CB,$05,$55       ; 8C66  FD CB 05 55  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$55       ; 8C6A  FD CB FB 55  BIT 2,(IY-$05) (non-standard encoding)
        LD D,(HL)                ; 8C6E  56
        DEC B                    ; 8C6F  05
        INC (HL)                 ; 8C70  34
        LD (DE),A                ; 8C71  12
        BIT 2,(HL)               ; 8C72  CB 56
        IM 1                     ; 8C74  ED 56
        DEC B                    ; 8C76  05
        INC (HL)                 ; 8C77  34
        LD (DE),A                ; 8C78  12
        LD D,(IX+$05)            ; 8C79  DD 56 05
        INC (HL)                 ; 8C7C  34
        LD (DE),A                ; 8C7D  12
        BIT 2,(IX+$05)           ; 8C7E  DD CB 05 56
        BIT 2,(IX-$05)           ; 8C82  DD CB FB 56
        LD D,(IY+$05)            ; 8C86  FD 56 05
        INC (HL)                 ; 8C89  34
        LD (DE),A                ; 8C8A  12
        BIT 2,(IY+$05)           ; 8C8B  FD CB 05 56
        BIT 2,(IY-$05)           ; 8C8F  FD CB FB 56
        LD D,A                   ; 8C93  57
        DEC B                    ; 8C94  05
        INC (HL)                 ; 8C95  34
        LD (DE),A                ; 8C96  12
        BIT 2,A                  ; 8C97  CB 57
        LD A,I                   ; 8C99  ED 57
        DEC B                    ; 8C9B  05
        INC (HL)                 ; 8C9C  34
        LD (DE),A                ; 8C9D  12
        DB $DD,$57               ; 8C9E  DD 57  LD D,A (non-standard encoding)
        DEC B                    ; 8CA0  05
        INC (HL)                 ; 8CA1  34
        LD (DE),A                ; 8CA2  12
        DB $DD,$CB,$05,$57       ; 8CA3  DD CB 05 57  BIT 2,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$57       ; 8CA7  DD CB FB 57  BIT 2,(IX-$05) (non-standard encoding)
        DB $FD,$57               ; 8CAB  FD 57  LD D,A (non-standard encoding)
        DEC B                    ; 8CAD  05
        INC (HL)                 ; 8CAE  34
        LD (DE),A                ; 8CAF  12
        DB $FD,$CB,$05,$57       ; 8CB0  FD CB 05 57  BIT 2,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$57       ; 8CB4  FD CB FB 57  BIT 2,(IY-$05) (non-standard encoding)
        LD E,B                   ; 8CB8  58
        DEC B                    ; 8CB9  05
        INC (HL)                 ; 8CBA  34
        LD (DE),A                ; 8CBB  12
        BIT 3,B                  ; 8CBC  CB 58
        IN E,(C)                 ; 8CBE  ED 58
        DEC B                    ; 8CC0  05
        INC (HL)                 ; 8CC1  34
        LD (DE),A                ; 8CC2  12
        DB $DD,$58               ; 8CC3  DD 58  LD E,B (non-standard encoding)
        DEC B                    ; 8CC5  05
        INC (HL)                 ; 8CC6  34
        LD (DE),A                ; 8CC7  12
        DB $DD,$CB,$05,$58       ; 8CC8  DD CB 05 58  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$58       ; 8CCC  DD CB FB 58  BIT 3,(IX-$05) (non-standard encoding)
        DB $FD,$58               ; 8CD0  FD 58  LD E,B (non-standard encoding)
        DEC B                    ; 8CD2  05
        INC (HL)                 ; 8CD3  34
        LD (DE),A                ; 8CD4  12
        DB $FD,$CB,$05,$58       ; 8CD5  FD CB 05 58  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$58       ; 8CD9  FD CB FB 58  BIT 3,(IY-$05) (non-standard encoding)
        LD E,C                   ; 8CDD  59
        DEC B                    ; 8CDE  05
        INC (HL)                 ; 8CDF  34
        LD (DE),A                ; 8CE0  12
        BIT 3,C                  ; 8CE1  CB 59
        OUT (C),E                ; 8CE3  ED 59
        DEC B                    ; 8CE5  05
        INC (HL)                 ; 8CE6  34
        LD (DE),A                ; 8CE7  12
        DB $DD,$59               ; 8CE8  DD 59  LD E,C (non-standard encoding)
        DEC B                    ; 8CEA  05
        INC (HL)                 ; 8CEB  34
        LD (DE),A                ; 8CEC  12
        DB $DD,$CB,$05,$59       ; 8CED  DD CB 05 59  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$59       ; 8CF1  DD CB FB 59  BIT 3,(IX-$05) (non-standard encoding)
        DB $FD,$59               ; 8CF5  FD 59  LD E,C (non-standard encoding)
        DEC B                    ; 8CF7  05
        INC (HL)                 ; 8CF8  34
        LD (DE),A                ; 8CF9  12
        DB $FD,$CB,$05,$59       ; 8CFA  FD CB 05 59  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$59       ; 8CFE  FD CB FB 59  BIT 3,(IY-$05) (non-standard encoding)
        LD E,D                   ; 8D02  5A
        DEC B                    ; 8D03  05
        INC (HL)                 ; 8D04  34
        LD (DE),A                ; 8D05  12
        BIT 3,D                  ; 8D06  CB 5A
        ADC HL,DE                ; 8D08  ED 5A
        DEC B                    ; 8D0A  05
        INC (HL)                 ; 8D0B  34
        LD (DE),A                ; 8D0C  12
        DB $DD,$5A               ; 8D0D  DD 5A  LD E,D (non-standard encoding)
        DEC B                    ; 8D0F  05
        INC (HL)                 ; 8D10  34
        LD (DE),A                ; 8D11  12
        DB $DD,$CB,$05,$5A       ; 8D12  DD CB 05 5A  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$5A       ; 8D16  DD CB FB 5A  BIT 3,(IX-$05) (non-standard encoding)
        DB $FD,$5A               ; 8D1A  FD 5A  LD E,D (non-standard encoding)
        DEC B                    ; 8D1C  05
        INC (HL)                 ; 8D1D  34
        LD (DE),A                ; 8D1E  12
        DB $FD,$CB,$05,$5A       ; 8D1F  FD CB 05 5A  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$5A       ; 8D23  FD CB FB 5A  BIT 3,(IY-$05) (non-standard encoding)
        LD E,E                   ; 8D27  5B
        DEC B                    ; 8D28  05
        INC (HL)                 ; 8D29  34
        LD (DE),A                ; 8D2A  12
        BIT 3,E                  ; 8D2B  CB 5B
        LD DE,($3405)            ; 8D2D  ED 5B 05 34
        LD (DE),A                ; 8D31  12
        DB $DD,$5B               ; 8D32  DD 5B  LD E,E (non-standard encoding)
        DEC B                    ; 8D34  05
        INC (HL)                 ; 8D35  34
        LD (DE),A                ; 8D36  12
        DB $DD,$CB,$05,$5B       ; 8D37  DD CB 05 5B  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$5B       ; 8D3B  DD CB FB 5B  BIT 3,(IX-$05) (non-standard encoding)
        DB $FD,$5B               ; 8D3F  FD 5B  LD E,E (non-standard encoding)
        DEC B                    ; 8D41  05
        INC (HL)                 ; 8D42  34
        LD (DE),A                ; 8D43  12
        DB $FD,$CB,$05,$5B       ; 8D44  FD CB 05 5B  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$5B       ; 8D48  FD CB FB 5B  BIT 3,(IY-$05) (non-standard encoding)
        LD E,H                   ; 8D4C  5C
        DEC B                    ; 8D4D  05
        INC (HL)                 ; 8D4E  34
        LD (DE),A                ; 8D4F  12
        BIT 3,H                  ; 8D50  CB 5C
        DB $ED,$5C               ; 8D52  ED 5C  NEG (non-standard encoding)
        DEC B                    ; 8D54  05
        INC (HL)                 ; 8D55  34
        LD (DE),A                ; 8D56  12
        LD E,IXH                 ; 8D57  DD 5C
        DEC B                    ; 8D59  05
        INC (HL)                 ; 8D5A  34
        LD (DE),A                ; 8D5B  12
        DB $DD,$CB,$05,$5C       ; 8D5C  DD CB 05 5C  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$5C       ; 8D60  DD CB FB 5C  BIT 3,(IX-$05) (non-standard encoding)
        LD E,IYH                 ; 8D64  FD 5C
        DEC B                    ; 8D66  05
        INC (HL)                 ; 8D67  34
        LD (DE),A                ; 8D68  12
        DB $FD,$CB,$05,$5C       ; 8D69  FD CB 05 5C  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$5C       ; 8D6D  FD CB FB 5C  BIT 3,(IY-$05) (non-standard encoding)
        LD E,L                   ; 8D71  5D
        DEC B                    ; 8D72  05
        INC (HL)                 ; 8D73  34
        LD (DE),A                ; 8D74  12
        BIT 3,L                  ; 8D75  CB 5D
        DB $ED,$5D               ; 8D77  ED 5D  RETN (non-standard encoding)
        DEC B                    ; 8D79  05
        INC (HL)                 ; 8D7A  34
        LD (DE),A                ; 8D7B  12
        LD E,IXL                 ; 8D7C  DD 5D
        DEC B                    ; 8D7E  05
        INC (HL)                 ; 8D7F  34
        LD (DE),A                ; 8D80  12
        DB $DD,$CB,$05,$5D       ; 8D81  DD CB 05 5D  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$5D       ; 8D85  DD CB FB 5D  BIT 3,(IX-$05) (non-standard encoding)
        LD E,IYL                 ; 8D89  FD 5D
        DEC B                    ; 8D8B  05
        INC (HL)                 ; 8D8C  34
        LD (DE),A                ; 8D8D  12
        DB $FD,$CB,$05,$5D       ; 8D8E  FD CB 05 5D  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$5D       ; 8D92  FD CB FB 5D  BIT 3,(IY-$05) (non-standard encoding)
        LD E,(HL)                ; 8D96  5E
        DEC B                    ; 8D97  05
        INC (HL)                 ; 8D98  34
        LD (DE),A                ; 8D99  12
        BIT 3,(HL)               ; 8D9A  CB 5E
        IM 2                     ; 8D9C  ED 5E
        DEC B                    ; 8D9E  05
        INC (HL)                 ; 8D9F  34
        LD (DE),A                ; 8DA0  12
        LD E,(IX+$05)            ; 8DA1  DD 5E 05
        INC (HL)                 ; 8DA4  34
        LD (DE),A                ; 8DA5  12
        BIT 3,(IX+$05)           ; 8DA6  DD CB 05 5E
        BIT 3,(IX-$05)           ; 8DAA  DD CB FB 5E
        LD E,(IY+$05)            ; 8DAE  FD 5E 05
        INC (HL)                 ; 8DB1  34
        LD (DE),A                ; 8DB2  12
        BIT 3,(IY+$05)           ; 8DB3  FD CB 05 5E
        BIT 3,(IY-$05)           ; 8DB7  FD CB FB 5E
        LD E,A                   ; 8DBB  5F
        DEC B                    ; 8DBC  05
        INC (HL)                 ; 8DBD  34
        LD (DE),A                ; 8DBE  12
        BIT 3,A                  ; 8DBF  CB 5F
        LD A,R                   ; 8DC1  ED 5F
        DEC B                    ; 8DC3  05
        INC (HL)                 ; 8DC4  34
        LD (DE),A                ; 8DC5  12
        DB $DD,$5F               ; 8DC6  DD 5F  LD E,A (non-standard encoding)
        DEC B                    ; 8DC8  05
        INC (HL)                 ; 8DC9  34
        LD (DE),A                ; 8DCA  12
        DB $DD,$CB,$05,$5F       ; 8DCB  DD CB 05 5F  BIT 3,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$5F       ; 8DCF  DD CB FB 5F  BIT 3,(IX-$05) (non-standard encoding)
        DB $FD,$5F               ; 8DD3  FD 5F  LD E,A (non-standard encoding)
        DEC B                    ; 8DD5  05
        INC (HL)                 ; 8DD6  34
        LD (DE),A                ; 8DD7  12
        DB $FD,$CB,$05,$5F       ; 8DD8  FD CB 05 5F  BIT 3,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$5F       ; 8DDC  FD CB FB 5F  BIT 3,(IY-$05) (non-standard encoding)
        LD H,B                   ; 8DE0  60
        DEC B                    ; 8DE1  05
        INC (HL)                 ; 8DE2  34
        LD (DE),A                ; 8DE3  12
        BIT 4,B                  ; 8DE4  CB 60
        IN H,(C)                 ; 8DE6  ED 60
        DEC B                    ; 8DE8  05
        INC (HL)                 ; 8DE9  34
        LD (DE),A                ; 8DEA  12
        LD IXH,B                 ; 8DEB  DD 60
        DEC B                    ; 8DED  05
        INC (HL)                 ; 8DEE  34
        LD (DE),A                ; 8DEF  12
        DB $DD,$CB,$05,$60       ; 8DF0  DD CB 05 60  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$60       ; 8DF4  DD CB FB 60  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,B                 ; 8DF8  FD 60
        DEC B                    ; 8DFA  05
        INC (HL)                 ; 8DFB  34
        LD (DE),A                ; 8DFC  12
        DB $FD,$CB,$05,$60       ; 8DFD  FD CB 05 60  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$60       ; 8E01  FD CB FB 60  BIT 4,(IY-$05) (non-standard encoding)
        LD H,C                   ; 8E05  61
        DEC B                    ; 8E06  05
        INC (HL)                 ; 8E07  34
        LD (DE),A                ; 8E08  12
        BIT 4,C                  ; 8E09  CB 61
        OUT (C),H                ; 8E0B  ED 61
        DEC B                    ; 8E0D  05
        INC (HL)                 ; 8E0E  34
        LD (DE),A                ; 8E0F  12
        LD IXH,C                 ; 8E10  DD 61
        DEC B                    ; 8E12  05
        INC (HL)                 ; 8E13  34
        LD (DE),A                ; 8E14  12
        DB $DD,$CB,$05,$61       ; 8E15  DD CB 05 61  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$61       ; 8E19  DD CB FB 61  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,C                 ; 8E1D  FD 61
        DEC B                    ; 8E1F  05
        INC (HL)                 ; 8E20  34
        LD (DE),A                ; 8E21  12
        DB $FD,$CB,$05,$61       ; 8E22  FD CB 05 61  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$61       ; 8E26  FD CB FB 61  BIT 4,(IY-$05) (non-standard encoding)
        LD H,D                   ; 8E2A  62
        DEC B                    ; 8E2B  05
        INC (HL)                 ; 8E2C  34
        LD (DE),A                ; 8E2D  12
        BIT 4,D                  ; 8E2E  CB 62
        SBC HL,HL                ; 8E30  ED 62
        DEC B                    ; 8E32  05
        INC (HL)                 ; 8E33  34
        LD (DE),A                ; 8E34  12
        LD IXH,D                 ; 8E35  DD 62
        DEC B                    ; 8E37  05
        INC (HL)                 ; 8E38  34
        LD (DE),A                ; 8E39  12
        DB $DD,$CB,$05,$62       ; 8E3A  DD CB 05 62  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$62       ; 8E3E  DD CB FB 62  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,D                 ; 8E42  FD 62
        DEC B                    ; 8E44  05
        INC (HL)                 ; 8E45  34
        LD (DE),A                ; 8E46  12
        DB $FD,$CB,$05,$62       ; 8E47  FD CB 05 62  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$62       ; 8E4B  FD CB FB 62  BIT 4,(IY-$05) (non-standard encoding)
        LD H,E                   ; 8E4F  63
        DEC B                    ; 8E50  05
        INC (HL)                 ; 8E51  34
        LD (DE),A                ; 8E52  12
        BIT 4,E                  ; 8E53  CB 63
        DB $ED,$63,$05,$34       ; 8E55  ED 63 05 34  LD ($3405),HL (non-standard encoding)
        LD (DE),A                ; 8E59  12
        LD IXH,E                 ; 8E5A  DD 63
        DEC B                    ; 8E5C  05
        INC (HL)                 ; 8E5D  34
        LD (DE),A                ; 8E5E  12
        DB $DD,$CB,$05,$63       ; 8E5F  DD CB 05 63  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$63       ; 8E63  DD CB FB 63  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,E                 ; 8E67  FD 63
        DEC B                    ; 8E69  05
        INC (HL)                 ; 8E6A  34
        LD (DE),A                ; 8E6B  12
        DB $FD,$CB,$05,$63       ; 8E6C  FD CB 05 63  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$63       ; 8E70  FD CB FB 63  BIT 4,(IY-$05) (non-standard encoding)
        LD H,H                   ; 8E74  64
        DEC B                    ; 8E75  05
        INC (HL)                 ; 8E76  34
        LD (DE),A                ; 8E77  12
        BIT 4,H                  ; 8E78  CB 64
        DB $ED,$64               ; 8E7A  ED 64  NEG (non-standard encoding)
        DEC B                    ; 8E7C  05
        INC (HL)                 ; 8E7D  34
        LD (DE),A                ; 8E7E  12
        LD IXH,IXH               ; 8E7F  DD 64
        DEC B                    ; 8E81  05
        INC (HL)                 ; 8E82  34
        LD (DE),A                ; 8E83  12
        DB $DD,$CB,$05,$64       ; 8E84  DD CB 05 64  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$64       ; 8E88  DD CB FB 64  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,IYH               ; 8E8C  FD 64
        DEC B                    ; 8E8E  05
        INC (HL)                 ; 8E8F  34
        LD (DE),A                ; 8E90  12
        DB $FD,$CB,$05,$64       ; 8E91  FD CB 05 64  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$64       ; 8E95  FD CB FB 64  BIT 4,(IY-$05) (non-standard encoding)
        LD H,L                   ; 8E99  65
        DEC B                    ; 8E9A  05
        INC (HL)                 ; 8E9B  34
        LD (DE),A                ; 8E9C  12
        BIT 4,L                  ; 8E9D  CB 65
        DB $ED,$65               ; 8E9F  ED 65  RETN (non-standard encoding)
        DEC B                    ; 8EA1  05
        INC (HL)                 ; 8EA2  34
        LD (DE),A                ; 8EA3  12
        LD IXH,IXL               ; 8EA4  DD 65
        DEC B                    ; 8EA6  05
        INC (HL)                 ; 8EA7  34
        LD (DE),A                ; 8EA8  12
        DB $DD,$CB,$05,$65       ; 8EA9  DD CB 05 65  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$65       ; 8EAD  DD CB FB 65  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,IYL               ; 8EB1  FD 65
        DEC B                    ; 8EB3  05
        INC (HL)                 ; 8EB4  34
        LD (DE),A                ; 8EB5  12
        DB $FD,$CB,$05,$65       ; 8EB6  FD CB 05 65  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$65       ; 8EBA  FD CB FB 65  BIT 4,(IY-$05) (non-standard encoding)
        LD H,(HL)                ; 8EBE  66
        DEC B                    ; 8EBF  05
        INC (HL)                 ; 8EC0  34
        LD (DE),A                ; 8EC1  12
        BIT 4,(HL)               ; 8EC2  CB 66
        DB $ED,$66               ; 8EC4  ED 66  IM 0 (non-standard encoding)
        DEC B                    ; 8EC6  05
        INC (HL)                 ; 8EC7  34
        LD (DE),A                ; 8EC8  12
        LD H,(IX+$05)            ; 8EC9  DD 66 05
        INC (HL)                 ; 8ECC  34
        LD (DE),A                ; 8ECD  12
        BIT 4,(IX+$05)           ; 8ECE  DD CB 05 66
        BIT 4,(IX-$05)           ; 8ED2  DD CB FB 66
        LD H,(IY+$05)            ; 8ED6  FD 66 05
        INC (HL)                 ; 8ED9  34
        LD (DE),A                ; 8EDA  12
        BIT 4,(IY+$05)           ; 8EDB  FD CB 05 66
        BIT 4,(IY-$05)           ; 8EDF  FD CB FB 66
        LD H,A                   ; 8EE3  67
        DEC B                    ; 8EE4  05
        INC (HL)                 ; 8EE5  34
        LD (DE),A                ; 8EE6  12
        BIT 4,A                  ; 8EE7  CB 67
        RRD                      ; 8EE9  ED 67
        DEC B                    ; 8EEB  05
        INC (HL)                 ; 8EEC  34
        LD (DE),A                ; 8EED  12
        LD IXH,A                 ; 8EEE  DD 67
        DEC B                    ; 8EF0  05
        INC (HL)                 ; 8EF1  34
        LD (DE),A                ; 8EF2  12
        DB $DD,$CB,$05,$67       ; 8EF3  DD CB 05 67  BIT 4,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$67       ; 8EF7  DD CB FB 67  BIT 4,(IX-$05) (non-standard encoding)
        LD IYH,A                 ; 8EFB  FD 67
        DEC B                    ; 8EFD  05
        INC (HL)                 ; 8EFE  34
        LD (DE),A                ; 8EFF  12
        DB $FD,$CB,$05,$67       ; 8F00  FD CB 05 67  BIT 4,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$67       ; 8F04  FD CB FB 67  BIT 4,(IY-$05) (non-standard encoding)
        LD L,B                   ; 8F08  68
        DEC B                    ; 8F09  05
        INC (HL)                 ; 8F0A  34
        LD (DE),A                ; 8F0B  12
        BIT 5,B                  ; 8F0C  CB 68
        IN L,(C)                 ; 8F0E  ED 68
        DEC B                    ; 8F10  05
        INC (HL)                 ; 8F11  34
        LD (DE),A                ; 8F12  12
        LD IXL,B                 ; 8F13  DD 68
        DEC B                    ; 8F15  05
        INC (HL)                 ; 8F16  34
        LD (DE),A                ; 8F17  12
        DB $DD,$CB,$05,$68       ; 8F18  DD CB 05 68  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$68       ; 8F1C  DD CB FB 68  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,B                 ; 8F20  FD 68
        DEC B                    ; 8F22  05
        INC (HL)                 ; 8F23  34
        LD (DE),A                ; 8F24  12
        DB $FD,$CB,$05,$68       ; 8F25  FD CB 05 68  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$68       ; 8F29  FD CB FB 68  BIT 5,(IY-$05) (non-standard encoding)
        LD L,C                   ; 8F2D  69
        DEC B                    ; 8F2E  05
        INC (HL)                 ; 8F2F  34
        LD (DE),A                ; 8F30  12
        BIT 5,C                  ; 8F31  CB 69
        OUT (C),L                ; 8F33  ED 69
        DEC B                    ; 8F35  05
        INC (HL)                 ; 8F36  34
        LD (DE),A                ; 8F37  12
        LD IXL,C                 ; 8F38  DD 69
        DEC B                    ; 8F3A  05
        INC (HL)                 ; 8F3B  34
        LD (DE),A                ; 8F3C  12
        DB $DD,$CB,$05,$69       ; 8F3D  DD CB 05 69  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$69       ; 8F41  DD CB FB 69  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,C                 ; 8F45  FD 69
        DEC B                    ; 8F47  05
        INC (HL)                 ; 8F48  34
        LD (DE),A                ; 8F49  12
        DB $FD,$CB,$05,$69       ; 8F4A  FD CB 05 69  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$69       ; 8F4E  FD CB FB 69  BIT 5,(IY-$05) (non-standard encoding)
        LD L,D                   ; 8F52  6A
        DEC B                    ; 8F53  05
        INC (HL)                 ; 8F54  34
        LD (DE),A                ; 8F55  12
        BIT 5,D                  ; 8F56  CB 6A
        ADC HL,HL                ; 8F58  ED 6A
        DEC B                    ; 8F5A  05
        INC (HL)                 ; 8F5B  34
        LD (DE),A                ; 8F5C  12
        LD IXL,D                 ; 8F5D  DD 6A
        DEC B                    ; 8F5F  05
        INC (HL)                 ; 8F60  34
        LD (DE),A                ; 8F61  12
        DB $DD,$CB,$05,$6A       ; 8F62  DD CB 05 6A  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$6A       ; 8F66  DD CB FB 6A  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,D                 ; 8F6A  FD 6A
        DEC B                    ; 8F6C  05
        INC (HL)                 ; 8F6D  34
        LD (DE),A                ; 8F6E  12
        DB $FD,$CB,$05,$6A       ; 8F6F  FD CB 05 6A  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$6A       ; 8F73  FD CB FB 6A  BIT 5,(IY-$05) (non-standard encoding)
        LD L,E                   ; 8F77  6B
        DEC B                    ; 8F78  05
        INC (HL)                 ; 8F79  34
        LD (DE),A                ; 8F7A  12
        BIT 5,E                  ; 8F7B  CB 6B
        DB $ED,$6B,$05,$34       ; 8F7D  ED 6B 05 34  LD HL,($3405) (non-standard encoding)
        LD (DE),A                ; 8F81  12
        LD IXL,E                 ; 8F82  DD 6B
        DEC B                    ; 8F84  05
        INC (HL)                 ; 8F85  34
        LD (DE),A                ; 8F86  12
        DB $DD,$CB,$05,$6B       ; 8F87  DD CB 05 6B  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$6B       ; 8F8B  DD CB FB 6B  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,E                 ; 8F8F  FD 6B
        DEC B                    ; 8F91  05
        INC (HL)                 ; 8F92  34
        LD (DE),A                ; 8F93  12
        DB $FD,$CB,$05,$6B       ; 8F94  FD CB 05 6B  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$6B       ; 8F98  FD CB FB 6B  BIT 5,(IY-$05) (non-standard encoding)
        LD L,H                   ; 8F9C  6C
        DEC B                    ; 8F9D  05
        INC (HL)                 ; 8F9E  34
        LD (DE),A                ; 8F9F  12
        BIT 5,H                  ; 8FA0  CB 6C
        DB $ED,$6C               ; 8FA2  ED 6C  NEG (non-standard encoding)
        DEC B                    ; 8FA4  05
        INC (HL)                 ; 8FA5  34
        LD (DE),A                ; 8FA6  12
        LD IXL,IXH               ; 8FA7  DD 6C
        DEC B                    ; 8FA9  05
        INC (HL)                 ; 8FAA  34
        LD (DE),A                ; 8FAB  12
        DB $DD,$CB,$05,$6C       ; 8FAC  DD CB 05 6C  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$6C       ; 8FB0  DD CB FB 6C  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,IYH               ; 8FB4  FD 6C
        DEC B                    ; 8FB6  05
        INC (HL)                 ; 8FB7  34
        LD (DE),A                ; 8FB8  12
        DB $FD,$CB,$05,$6C       ; 8FB9  FD CB 05 6C  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$6C       ; 8FBD  FD CB FB 6C  BIT 5,(IY-$05) (non-standard encoding)
        LD L,L                   ; 8FC1  6D
        DEC B                    ; 8FC2  05
        INC (HL)                 ; 8FC3  34
        LD (DE),A                ; 8FC4  12
        BIT 5,L                  ; 8FC5  CB 6D
        DB $ED,$6D               ; 8FC7  ED 6D  RETN (non-standard encoding)
        DEC B                    ; 8FC9  05
        INC (HL)                 ; 8FCA  34
        LD (DE),A                ; 8FCB  12
        LD IXL,IXL               ; 8FCC  DD 6D
        DEC B                    ; 8FCE  05
        INC (HL)                 ; 8FCF  34
        LD (DE),A                ; 8FD0  12
        DB $DD,$CB,$05,$6D       ; 8FD1  DD CB 05 6D  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$6D       ; 8FD5  DD CB FB 6D  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,IYL               ; 8FD9  FD 6D
        DEC B                    ; 8FDB  05
        INC (HL)                 ; 8FDC  34
        LD (DE),A                ; 8FDD  12
        DB $FD,$CB,$05,$6D       ; 8FDE  FD CB 05 6D  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$6D       ; 8FE2  FD CB FB 6D  BIT 5,(IY-$05) (non-standard encoding)
        LD L,(HL)                ; 8FE6  6E
        DEC B                    ; 8FE7  05
        INC (HL)                 ; 8FE8  34
        LD (DE),A                ; 8FE9  12
        BIT 5,(HL)               ; 8FEA  CB 6E
        DB $ED,$6E               ; 8FEC  ED 6E  IM 0/1 (non-standard encoding)
        DEC B                    ; 8FEE  05
        INC (HL)                 ; 8FEF  34
        LD (DE),A                ; 8FF0  12
        LD L,(IX+$05)            ; 8FF1  DD 6E 05
        INC (HL)                 ; 8FF4  34
        LD (DE),A                ; 8FF5  12
        BIT 5,(IX+$05)           ; 8FF6  DD CB 05 6E
        BIT 5,(IX-$05)           ; 8FFA  DD CB FB 6E
        LD L,(IY+$05)            ; 8FFE  FD 6E 05
        INC (HL)                 ; 9001  34
        LD (DE),A                ; 9002  12
        BIT 5,(IY+$05)           ; 9003  FD CB 05 6E
        BIT 5,(IY-$05)           ; 9007  FD CB FB 6E
        LD L,A                   ; 900B  6F
        DEC B                    ; 900C  05
        INC (HL)                 ; 900D  34
        LD (DE),A                ; 900E  12
        BIT 5,A                  ; 900F  CB 6F
        RLD                      ; 9011  ED 6F
        DEC B                    ; 9013  05
        INC (HL)                 ; 9014  34
        LD (DE),A                ; 9015  12
        LD IXL,A                 ; 9016  DD 6F
        DEC B                    ; 9018  05
        INC (HL)                 ; 9019  34
        LD (DE),A                ; 901A  12
        DB $DD,$CB,$05,$6F       ; 901B  DD CB 05 6F  BIT 5,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$6F       ; 901F  DD CB FB 6F  BIT 5,(IX-$05) (non-standard encoding)
        LD IYL,A                 ; 9023  FD 6F
        DEC B                    ; 9025  05
        INC (HL)                 ; 9026  34
        LD (DE),A                ; 9027  12
        DB $FD,$CB,$05,$6F       ; 9028  FD CB 05 6F  BIT 5,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$6F       ; 902C  FD CB FB 6F  BIT 5,(IY-$05) (non-standard encoding)
        LD (HL),B                ; 9030  70
        DEC B                    ; 9031  05
        INC (HL)                 ; 9032  34
        LD (DE),A                ; 9033  12
        BIT 6,B                  ; 9034  CB 70
        IN (C)                   ; 9036  ED 70
        DEC B                    ; 9038  05
        INC (HL)                 ; 9039  34
        LD (DE),A                ; 903A  12
        LD (IX+$05),B            ; 903B  DD 70 05
        INC (HL)                 ; 903E  34
        LD (DE),A                ; 903F  12
        DB $DD,$CB,$05,$70       ; 9040  DD CB 05 70  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$70       ; 9044  DD CB FB 70  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),B            ; 9048  FD 70 05
        INC (HL)                 ; 904B  34
        LD (DE),A                ; 904C  12
        DB $FD,$CB,$05,$70       ; 904D  FD CB 05 70  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$70       ; 9051  FD CB FB 70  BIT 6,(IY-$05) (non-standard encoding)
        LD (HL),C                ; 9055  71
        DEC B                    ; 9056  05
        INC (HL)                 ; 9057  34
        LD (DE),A                ; 9058  12
        BIT 6,C                  ; 9059  CB 71
        OUT (C),0                ; 905B  ED 71
        DEC B                    ; 905D  05
        INC (HL)                 ; 905E  34
        LD (DE),A                ; 905F  12
        LD (IX+$05),C            ; 9060  DD 71 05
        INC (HL)                 ; 9063  34
        LD (DE),A                ; 9064  12
        DB $DD,$CB,$05,$71       ; 9065  DD CB 05 71  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$71       ; 9069  DD CB FB 71  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),C            ; 906D  FD 71 05
        INC (HL)                 ; 9070  34
        LD (DE),A                ; 9071  12
        DB $FD,$CB,$05,$71       ; 9072  FD CB 05 71  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$71       ; 9076  FD CB FB 71  BIT 6,(IY-$05) (non-standard encoding)
        LD (HL),D                ; 907A  72
        DEC B                    ; 907B  05
        INC (HL)                 ; 907C  34
        LD (DE),A                ; 907D  12
        BIT 6,D                  ; 907E  CB 72
        SBC HL,SP                ; 9080  ED 72
        DEC B                    ; 9082  05
        INC (HL)                 ; 9083  34
        LD (DE),A                ; 9084  12
        LD (IX+$05),D            ; 9085  DD 72 05
        INC (HL)                 ; 9088  34
        LD (DE),A                ; 9089  12
        DB $DD,$CB,$05,$72       ; 908A  DD CB 05 72  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$72       ; 908E  DD CB FB 72  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),D            ; 9092  FD 72 05
        INC (HL)                 ; 9095  34
        LD (DE),A                ; 9096  12
        DB $FD,$CB,$05,$72       ; 9097  FD CB 05 72  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$72       ; 909B  FD CB FB 72  BIT 6,(IY-$05) (non-standard encoding)
        LD (HL),E                ; 909F  73
        DEC B                    ; 90A0  05
        INC (HL)                 ; 90A1  34
        LD (DE),A                ; 90A2  12
        BIT 6,E                  ; 90A3  CB 73
        LD ($3405),SP            ; 90A5  ED 73 05 34
        LD (DE),A                ; 90A9  12
        LD (IX+$05),E            ; 90AA  DD 73 05
        INC (HL)                 ; 90AD  34
        LD (DE),A                ; 90AE  12
        DB $DD,$CB,$05,$73       ; 90AF  DD CB 05 73  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$73       ; 90B3  DD CB FB 73  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),E            ; 90B7  FD 73 05
        INC (HL)                 ; 90BA  34
        LD (DE),A                ; 90BB  12
        DB $FD,$CB,$05,$73       ; 90BC  FD CB 05 73  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$73       ; 90C0  FD CB FB 73  BIT 6,(IY-$05) (non-standard encoding)
        LD (HL),H                ; 90C4  74
        DEC B                    ; 90C5  05
        INC (HL)                 ; 90C6  34
        LD (DE),A                ; 90C7  12
        BIT 6,H                  ; 90C8  CB 74
        DB $ED,$74               ; 90CA  ED 74  NEG (non-standard encoding)
        DEC B                    ; 90CC  05
        INC (HL)                 ; 90CD  34
        LD (DE),A                ; 90CE  12
        LD (IX+$05),H            ; 90CF  DD 74 05
        INC (HL)                 ; 90D2  34
        LD (DE),A                ; 90D3  12
        DB $DD,$CB,$05,$74       ; 90D4  DD CB 05 74  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$74       ; 90D8  DD CB FB 74  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),H            ; 90DC  FD 74 05
        INC (HL)                 ; 90DF  34
        LD (DE),A                ; 90E0  12
        DB $FD,$CB,$05,$74       ; 90E1  FD CB 05 74  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$74       ; 90E5  FD CB FB 74  BIT 6,(IY-$05) (non-standard encoding)
        LD (HL),L                ; 90E9  75
        DEC B                    ; 90EA  05
        INC (HL)                 ; 90EB  34
        LD (DE),A                ; 90EC  12
        BIT 6,L                  ; 90ED  CB 75
        DB $ED,$75               ; 90EF  ED 75  RETN (non-standard encoding)
        DEC B                    ; 90F1  05
        INC (HL)                 ; 90F2  34
        LD (DE),A                ; 90F3  12
        LD (IX+$05),L            ; 90F4  DD 75 05
        INC (HL)                 ; 90F7  34
        LD (DE),A                ; 90F8  12
        DB $DD,$CB,$05,$75       ; 90F9  DD CB 05 75  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$75       ; 90FD  DD CB FB 75  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),L            ; 9101  FD 75 05
        INC (HL)                 ; 9104  34
        LD (DE),A                ; 9105  12
        DB $FD,$CB,$05,$75       ; 9106  FD CB 05 75  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$75       ; 910A  FD CB FB 75  BIT 6,(IY-$05) (non-standard encoding)
        HALT                     ; 910E  76
        DEC B                    ; 910F  05
        INC (HL)                 ; 9110  34
        LD (DE),A                ; 9111  12
        BIT 6,(HL)               ; 9112  CB 76
        DB $ED,$76               ; 9114  ED 76  IM 1 (non-standard encoding)
        DEC B                    ; 9116  05
        INC (HL)                 ; 9117  34
        LD (DE),A                ; 9118  12
        DB $DD,$76               ; 9119  DD 76  HALT (non-standard encoding)
        DEC B                    ; 911B  05
        INC (HL)                 ; 911C  34
        LD (DE),A                ; 911D  12
        BIT 6,(IX+$05)           ; 911E  DD CB 05 76
        BIT 6,(IX-$05)           ; 9122  DD CB FB 76
        DB $FD,$76               ; 9126  FD 76  HALT (non-standard encoding)
        DEC B                    ; 9128  05
        INC (HL)                 ; 9129  34
        LD (DE),A                ; 912A  12
        BIT 6,(IY+$05)           ; 912B  FD CB 05 76
        BIT 6,(IY-$05)           ; 912F  FD CB FB 76
        LD (HL),A                ; 9133  77
        DEC B                    ; 9134  05
        INC (HL)                 ; 9135  34
        LD (DE),A                ; 9136  12
        BIT 6,A                  ; 9137  CB 77
        DB $ED,$77               ; 9139  ED 77  NOP ; undocumented ED
        DEC B                    ; 913B  05
        INC (HL)                 ; 913C  34
        LD (DE),A                ; 913D  12
        LD (IX+$05),A            ; 913E  DD 77 05
        INC (HL)                 ; 9141  34
        LD (DE),A                ; 9142  12
        DB $DD,$CB,$05,$77       ; 9143  DD CB 05 77  BIT 6,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$77       ; 9147  DD CB FB 77  BIT 6,(IX-$05) (non-standard encoding)
        LD (IY+$05),A            ; 914B  FD 77 05
        INC (HL)                 ; 914E  34
        LD (DE),A                ; 914F  12
        DB $FD,$CB,$05,$77       ; 9150  FD CB 05 77  BIT 6,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$77       ; 9154  FD CB FB 77  BIT 6,(IY-$05) (non-standard encoding)
        LD A,B                   ; 9158  78
        DEC B                    ; 9159  05
        INC (HL)                 ; 915A  34
        LD (DE),A                ; 915B  12
        BIT 7,B                  ; 915C  CB 78
        IN A,(C)                 ; 915E  ED 78
        DEC B                    ; 9160  05
        INC (HL)                 ; 9161  34
        LD (DE),A                ; 9162  12
        DB $DD,$78               ; 9163  DD 78  LD A,B (non-standard encoding)
        DEC B                    ; 9165  05
        INC (HL)                 ; 9166  34
        LD (DE),A                ; 9167  12
        DB $DD,$CB,$05,$78       ; 9168  DD CB 05 78  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$78       ; 916C  DD CB FB 78  BIT 7,(IX-$05) (non-standard encoding)
        DB $FD,$78               ; 9170  FD 78  LD A,B (non-standard encoding)
        DEC B                    ; 9172  05
        INC (HL)                 ; 9173  34
        LD (DE),A                ; 9174  12
        DB $FD,$CB,$05,$78       ; 9175  FD CB 05 78  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$78       ; 9179  FD CB FB 78  BIT 7,(IY-$05) (non-standard encoding)
        LD A,C                   ; 917D  79
        DEC B                    ; 917E  05
        INC (HL)                 ; 917F  34
        LD (DE),A                ; 9180  12
        BIT 7,C                  ; 9181  CB 79
        OUT (C),A                ; 9183  ED 79
        DEC B                    ; 9185  05
        INC (HL)                 ; 9186  34
        LD (DE),A                ; 9187  12
        DB $DD,$79               ; 9188  DD 79  LD A,C (non-standard encoding)
        DEC B                    ; 918A  05
        INC (HL)                 ; 918B  34
        LD (DE),A                ; 918C  12
        DB $DD,$CB,$05,$79       ; 918D  DD CB 05 79  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$79       ; 9191  DD CB FB 79  BIT 7,(IX-$05) (non-standard encoding)
        DB $FD,$79               ; 9195  FD 79  LD A,C (non-standard encoding)
        DEC B                    ; 9197  05
        INC (HL)                 ; 9198  34
        LD (DE),A                ; 9199  12
        DB $FD,$CB,$05,$79       ; 919A  FD CB 05 79  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$79       ; 919E  FD CB FB 79  BIT 7,(IY-$05) (non-standard encoding)
        LD A,D                   ; 91A2  7A
        DEC B                    ; 91A3  05
        INC (HL)                 ; 91A4  34
        LD (DE),A                ; 91A5  12
        BIT 7,D                  ; 91A6  CB 7A
        ADC HL,SP                ; 91A8  ED 7A
        DEC B                    ; 91AA  05
        INC (HL)                 ; 91AB  34
        LD (DE),A                ; 91AC  12
        DB $DD,$7A               ; 91AD  DD 7A  LD A,D (non-standard encoding)
        DEC B                    ; 91AF  05
        INC (HL)                 ; 91B0  34
        LD (DE),A                ; 91B1  12
        DB $DD,$CB,$05,$7A       ; 91B2  DD CB 05 7A  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$7A       ; 91B6  DD CB FB 7A  BIT 7,(IX-$05) (non-standard encoding)
        DB $FD,$7A               ; 91BA  FD 7A  LD A,D (non-standard encoding)
        DEC B                    ; 91BC  05
        INC (HL)                 ; 91BD  34
        LD (DE),A                ; 91BE  12
        DB $FD,$CB,$05,$7A       ; 91BF  FD CB 05 7A  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$7A       ; 91C3  FD CB FB 7A  BIT 7,(IY-$05) (non-standard encoding)
        LD A,E                   ; 91C7  7B
        DEC B                    ; 91C8  05
        INC (HL)                 ; 91C9  34
        LD (DE),A                ; 91CA  12
        BIT 7,E                  ; 91CB  CB 7B
        LD SP,($3405)            ; 91CD  ED 7B 05 34
        LD (DE),A                ; 91D1  12
        DB $DD,$7B               ; 91D2  DD 7B  LD A,E (non-standard encoding)
        DEC B                    ; 91D4  05
        INC (HL)                 ; 91D5  34
        LD (DE),A                ; 91D6  12
        DB $DD,$CB,$05,$7B       ; 91D7  DD CB 05 7B  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$7B       ; 91DB  DD CB FB 7B  BIT 7,(IX-$05) (non-standard encoding)
        DB $FD,$7B               ; 91DF  FD 7B  LD A,E (non-standard encoding)
        DEC B                    ; 91E1  05
        INC (HL)                 ; 91E2  34
        LD (DE),A                ; 91E3  12
        DB $FD,$CB,$05,$7B       ; 91E4  FD CB 05 7B  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$7B       ; 91E8  FD CB FB 7B  BIT 7,(IY-$05) (non-standard encoding)
        LD A,H                   ; 91EC  7C
        DEC B                    ; 91ED  05
        INC (HL)                 ; 91EE  34
        LD (DE),A                ; 91EF  12
        BIT 7,H                  ; 91F0  CB 7C
        DB $ED,$7C               ; 91F2  ED 7C  NEG (non-standard encoding)
        DEC B                    ; 91F4  05
        INC (HL)                 ; 91F5  34
        LD (DE),A                ; 91F6  12
        LD A,IXH                 ; 91F7  DD 7C
        DEC B                    ; 91F9  05
        INC (HL)                 ; 91FA  34
        LD (DE),A                ; 91FB  12
        DB $DD,$CB,$05,$7C       ; 91FC  DD CB 05 7C  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$7C       ; 9200  DD CB FB 7C  BIT 7,(IX-$05) (non-standard encoding)
        LD A,IYH                 ; 9204  FD 7C
        DEC B                    ; 9206  05
        INC (HL)                 ; 9207  34
        LD (DE),A                ; 9208  12
        DB $FD,$CB,$05,$7C       ; 9209  FD CB 05 7C  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$7C       ; 920D  FD CB FB 7C  BIT 7,(IY-$05) (non-standard encoding)
        LD A,L                   ; 9211  7D
        DEC B                    ; 9212  05
        INC (HL)                 ; 9213  34
        LD (DE),A                ; 9214  12
        BIT 7,L                  ; 9215  CB 7D
        DB $ED,$7D               ; 9217  ED 7D  RETN (non-standard encoding)
        DEC B                    ; 9219  05
        INC (HL)                 ; 921A  34
        LD (DE),A                ; 921B  12
        LD A,IXL                 ; 921C  DD 7D
        DEC B                    ; 921E  05
        INC (HL)                 ; 921F  34
        LD (DE),A                ; 9220  12
        DB $DD,$CB,$05,$7D       ; 9221  DD CB 05 7D  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$7D       ; 9225  DD CB FB 7D  BIT 7,(IX-$05) (non-standard encoding)
        LD A,IYL                 ; 9229  FD 7D
        DEC B                    ; 922B  05
        INC (HL)                 ; 922C  34
        LD (DE),A                ; 922D  12
        DB $FD,$CB,$05,$7D       ; 922E  FD CB 05 7D  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$7D       ; 9232  FD CB FB 7D  BIT 7,(IY-$05) (non-standard encoding)
        LD A,(HL)                ; 9236  7E
        DEC B                    ; 9237  05
        INC (HL)                 ; 9238  34
        LD (DE),A                ; 9239  12
        BIT 7,(HL)               ; 923A  CB 7E
        DB $ED,$7E               ; 923C  ED 7E  IM 2 (non-standard encoding)
        DEC B                    ; 923E  05
        INC (HL)                 ; 923F  34
        LD (DE),A                ; 9240  12
        LD A,(IX+$05)            ; 9241  DD 7E 05
        INC (HL)                 ; 9244  34
        LD (DE),A                ; 9245  12
        BIT 7,(IX+$05)           ; 9246  DD CB 05 7E
        BIT 7,(IX-$05)           ; 924A  DD CB FB 7E
        LD A,(IY+$05)            ; 924E  FD 7E 05
        INC (HL)                 ; 9251  34
        LD (DE),A                ; 9252  12
        BIT 7,(IY+$05)           ; 9253  FD CB 05 7E
        BIT 7,(IY-$05)           ; 9257  FD CB FB 7E
        LD A,A                   ; 925B  7F
        DEC B                    ; 925C  05
        INC (HL)                 ; 925D  34
        LD (DE),A                ; 925E  12
        BIT 7,A                  ; 925F  CB 7F
        DB $ED,$7F               ; 9261  ED 7F  NOP ; undocumented ED
        DEC B                    ; 9263  05
        INC (HL)                 ; 9264  34
        LD (DE),A                ; 9265  12
        DB $DD,$7F               ; 9266  DD 7F  LD A,A (non-standard encoding)
        DEC B                    ; 9268  05
        INC (HL)                 ; 9269  34
        LD (DE),A                ; 926A  12
        DB $DD,$CB,$05,$7F       ; 926B  DD CB 05 7F  BIT 7,(IX+$05) (non-standard encoding)
        DB $DD,$CB,$FB,$7F       ; 926F  DD CB FB 7F  BIT 7,(IX-$05) (non-standard encoding)
        DB $FD,$7F               ; 9273  FD 7F  LD A,A (non-standard encoding)
        DEC B                    ; 9275  05
        INC (HL)                 ; 9276  34
        LD (DE),A                ; 9277  12
        DB $FD,$CB,$05,$7F       ; 9278  FD CB 05 7F  BIT 7,(IY+$05) (non-standard encoding)
        DB $FD,$CB,$FB,$7F       ; 927C  FD CB FB 7F  BIT 7,(IY-$05) (non-standard encoding)
        ADD A,B                  ; 9280  80
        DEC B                    ; 9281  05
        INC (HL)                 ; 9282  34
        LD (DE),A                ; 9283  12
        RES 0,B                  ; 9284  CB 80
        DB $ED,$80               ; 9286  ED 80  invalid ED opcode
        DEC B                    ; 9288  05
        INC (HL)                 ; 9289  34
        LD (DE),A                ; 928A  12
        DB $DD,$80               ; 928B  DD 80  ADD A,B (non-standard encoding)
        DEC B                    ; 928D  05
        INC (HL)                 ; 928E  34
        LD (DE),A                ; 928F  12
        RES 0,(IX+$05),B         ; 9290  DD CB 05 80
        RES 0,(IX-$05),B         ; 9294  DD CB FB 80
        DB $FD,$80               ; 9298  FD 80  ADD A,B (non-standard encoding)
        DEC B                    ; 929A  05
        INC (HL)                 ; 929B  34
        LD (DE),A                ; 929C  12
        RES 0,(IY+$05),B         ; 929D  FD CB 05 80
        RES 0,(IY-$05),B         ; 92A1  FD CB FB 80
        ADD A,C                  ; 92A5  81
        DEC B                    ; 92A6  05
        INC (HL)                 ; 92A7  34
        LD (DE),A                ; 92A8  12
        RES 0,C                  ; 92A9  CB 81
        DB $ED,$81               ; 92AB  ED 81  invalid ED opcode
        DEC B                    ; 92AD  05
        INC (HL)                 ; 92AE  34
        LD (DE),A                ; 92AF  12
        DB $DD,$81               ; 92B0  DD 81  ADD A,C (non-standard encoding)
        DEC B                    ; 92B2  05
        INC (HL)                 ; 92B3  34
        LD (DE),A                ; 92B4  12
        RES 0,(IX+$05),C         ; 92B5  DD CB 05 81
        RES 0,(IX-$05),C         ; 92B9  DD CB FB 81
        DB $FD,$81               ; 92BD  FD 81  ADD A,C (non-standard encoding)
        DEC B                    ; 92BF  05
        INC (HL)                 ; 92C0  34
        LD (DE),A                ; 92C1  12
        RES 0,(IY+$05),C         ; 92C2  FD CB 05 81
        RES 0,(IY-$05),C         ; 92C6  FD CB FB 81
        ADD A,D                  ; 92CA  82
        DEC B                    ; 92CB  05
        INC (HL)                 ; 92CC  34
        LD (DE),A                ; 92CD  12
        RES 0,D                  ; 92CE  CB 82
        DB $ED,$82               ; 92D0  ED 82  invalid ED opcode
        DEC B                    ; 92D2  05
        INC (HL)                 ; 92D3  34
        LD (DE),A                ; 92D4  12
        DB $DD,$82               ; 92D5  DD 82  ADD A,D (non-standard encoding)
        DEC B                    ; 92D7  05
        INC (HL)                 ; 92D8  34
        LD (DE),A                ; 92D9  12
        RES 0,(IX+$05),D         ; 92DA  DD CB 05 82
        RES 0,(IX-$05),D         ; 92DE  DD CB FB 82
        DB $FD,$82               ; 92E2  FD 82  ADD A,D (non-standard encoding)
        DEC B                    ; 92E4  05
        INC (HL)                 ; 92E5  34
        LD (DE),A                ; 92E6  12
        RES 0,(IY+$05),D         ; 92E7  FD CB 05 82
        RES 0,(IY-$05),D         ; 92EB  FD CB FB 82
        ADD A,E                  ; 92EF  83
        DEC B                    ; 92F0  05
        INC (HL)                 ; 92F1  34
        LD (DE),A                ; 92F2  12
        RES 0,E                  ; 92F3  CB 83
        DB $ED,$83               ; 92F5  ED 83  invalid ED opcode
        DEC B                    ; 92F7  05
        INC (HL)                 ; 92F8  34
        LD (DE),A                ; 92F9  12
        DB $DD,$83               ; 92FA  DD 83  ADD A,E (non-standard encoding)
        DEC B                    ; 92FC  05
        INC (HL)                 ; 92FD  34
        LD (DE),A                ; 92FE  12
        RES 0,(IX+$05),E         ; 92FF  DD CB 05 83
        RES 0,(IX-$05),E         ; 9303  DD CB FB 83
        DB $FD,$83               ; 9307  FD 83  ADD A,E (non-standard encoding)
        DEC B                    ; 9309  05
        INC (HL)                 ; 930A  34
        LD (DE),A                ; 930B  12
        RES 0,(IY+$05),E         ; 930C  FD CB 05 83
        RES 0,(IY-$05),E         ; 9310  FD CB FB 83
        ADD A,H                  ; 9314  84
        DEC B                    ; 9315  05
        INC (HL)                 ; 9316  34
        LD (DE),A                ; 9317  12
        RES 0,H                  ; 9318  CB 84
        DB $ED,$84               ; 931A  ED 84  invalid ED opcode
        DEC B                    ; 931C  05
        INC (HL)                 ; 931D  34
        LD (DE),A                ; 931E  12
        ADD A,IXH                ; 931F  DD 84
        DEC B                    ; 9321  05
        INC (HL)                 ; 9322  34
        LD (DE),A                ; 9323  12
        RES 0,(IX+$05),H         ; 9324  DD CB 05 84
        RES 0,(IX-$05),H         ; 9328  DD CB FB 84
        ADD A,IYH                ; 932C  FD 84
        DEC B                    ; 932E  05
        INC (HL)                 ; 932F  34
        LD (DE),A                ; 9330  12
        RES 0,(IY+$05),H         ; 9331  FD CB 05 84
        RES 0,(IY-$05),H         ; 9335  FD CB FB 84
        ADD A,L                  ; 9339  85
        DEC B                    ; 933A  05
        INC (HL)                 ; 933B  34
        LD (DE),A                ; 933C  12
        RES 0,L                  ; 933D  CB 85
        DB $ED,$85               ; 933F  ED 85  invalid ED opcode
        DEC B                    ; 9341  05
        INC (HL)                 ; 9342  34
        LD (DE),A                ; 9343  12
        ADD A,IXL                ; 9344  DD 85
        DEC B                    ; 9346  05
        INC (HL)                 ; 9347  34
        LD (DE),A                ; 9348  12
        RES 0,(IX+$05),L         ; 9349  DD CB 05 85
        RES 0,(IX-$05),L         ; 934D  DD CB FB 85
        ADD A,IYL                ; 9351  FD 85
        DEC B                    ; 9353  05
        INC (HL)                 ; 9354  34
        LD (DE),A                ; 9355  12
        RES 0,(IY+$05),L         ; 9356  FD CB 05 85
        RES 0,(IY-$05),L         ; 935A  FD CB FB 85
        ADD A,(HL)               ; 935E  86
        DEC B                    ; 935F  05
        INC (HL)                 ; 9360  34
        LD (DE),A                ; 9361  12
        RES 0,(HL)               ; 9362  CB 86
        DB $ED,$86               ; 9364  ED 86  invalid ED opcode
        DEC B                    ; 9366  05
        INC (HL)                 ; 9367  34
        LD (DE),A                ; 9368  12
        ADD A,(IX+$05)           ; 9369  DD 86 05
        INC (HL)                 ; 936C  34
        LD (DE),A                ; 936D  12
        RES 0,(IX+$05)           ; 936E  DD CB 05 86
        RES 0,(IX-$05)           ; 9372  DD CB FB 86
        ADD A,(IY+$05)           ; 9376  FD 86 05
        INC (HL)                 ; 9379  34
        LD (DE),A                ; 937A  12
        RES 0,(IY+$05)           ; 937B  FD CB 05 86
        RES 0,(IY-$05)           ; 937F  FD CB FB 86
        ADD A,A                  ; 9383  87
        DEC B                    ; 9384  05
        INC (HL)                 ; 9385  34
        LD (DE),A                ; 9386  12
        RES 0,A                  ; 9387  CB 87
        DB $ED,$87               ; 9389  ED 87  invalid ED opcode
        DEC B                    ; 938B  05
        INC (HL)                 ; 938C  34
        LD (DE),A                ; 938D  12
        DB $DD,$87               ; 938E  DD 87  ADD A,A (non-standard encoding)
        DEC B                    ; 9390  05
        INC (HL)                 ; 9391  34
        LD (DE),A                ; 9392  12
        RES 0,(IX+$05),A         ; 9393  DD CB 05 87
        RES 0,(IX-$05),A         ; 9397  DD CB FB 87
        DB $FD,$87               ; 939B  FD 87  ADD A,A (non-standard encoding)
        DEC B                    ; 939D  05
        INC (HL)                 ; 939E  34
        LD (DE),A                ; 939F  12
        RES 0,(IY+$05),A         ; 93A0  FD CB 05 87
        RES 0,(IY-$05),A         ; 93A4  FD CB FB 87
        ADC A,B                  ; 93A8  88
        DEC B                    ; 93A9  05
        INC (HL)                 ; 93AA  34
        LD (DE),A                ; 93AB  12
        RES 1,B                  ; 93AC  CB 88
        DB $ED,$88               ; 93AE  ED 88  invalid ED opcode
        DEC B                    ; 93B0  05
        INC (HL)                 ; 93B1  34
        LD (DE),A                ; 93B2  12
        DB $DD,$88               ; 93B3  DD 88  ADC A,B (non-standard encoding)
        DEC B                    ; 93B5  05
        INC (HL)                 ; 93B6  34
        LD (DE),A                ; 93B7  12
        RES 1,(IX+$05),B         ; 93B8  DD CB 05 88
        RES 1,(IX-$05),B         ; 93BC  DD CB FB 88
        DB $FD,$88               ; 93C0  FD 88  ADC A,B (non-standard encoding)
        DEC B                    ; 93C2  05
        INC (HL)                 ; 93C3  34
        LD (DE),A                ; 93C4  12
        RES 1,(IY+$05),B         ; 93C5  FD CB 05 88
        RES 1,(IY-$05),B         ; 93C9  FD CB FB 88
        ADC A,C                  ; 93CD  89
        DEC B                    ; 93CE  05
        INC (HL)                 ; 93CF  34
        LD (DE),A                ; 93D0  12
        RES 1,C                  ; 93D1  CB 89
        DB $ED,$89               ; 93D3  ED 89  invalid ED opcode
        DEC B                    ; 93D5  05
        INC (HL)                 ; 93D6  34
        LD (DE),A                ; 93D7  12
        DB $DD,$89               ; 93D8  DD 89  ADC A,C (non-standard encoding)
        DEC B                    ; 93DA  05
        INC (HL)                 ; 93DB  34
        LD (DE),A                ; 93DC  12
        RES 1,(IX+$05),C         ; 93DD  DD CB 05 89
        RES 1,(IX-$05),C         ; 93E1  DD CB FB 89
        DB $FD,$89               ; 93E5  FD 89  ADC A,C (non-standard encoding)
        DEC B                    ; 93E7  05
        INC (HL)                 ; 93E8  34
        LD (DE),A                ; 93E9  12
        RES 1,(IY+$05),C         ; 93EA  FD CB 05 89
        RES 1,(IY-$05),C         ; 93EE  FD CB FB 89
        ADC A,D                  ; 93F2  8A
        DEC B                    ; 93F3  05
        INC (HL)                 ; 93F4  34
        LD (DE),A                ; 93F5  12
        RES 1,D                  ; 93F6  CB 8A
        DB $ED,$8A               ; 93F8  ED 8A  invalid ED opcode
        DEC B                    ; 93FA  05
        INC (HL)                 ; 93FB  34
        LD (DE),A                ; 93FC  12
        DB $DD,$8A               ; 93FD  DD 8A  ADC A,D (non-standard encoding)
        DEC B                    ; 93FF  05
        INC (HL)                 ; 9400  34
        LD (DE),A                ; 9401  12
        RES 1,(IX+$05),D         ; 9402  DD CB 05 8A
        RES 1,(IX-$05),D         ; 9406  DD CB FB 8A
        DB $FD,$8A               ; 940A  FD 8A  ADC A,D (non-standard encoding)
        DEC B                    ; 940C  05
        INC (HL)                 ; 940D  34
        LD (DE),A                ; 940E  12
        RES 1,(IY+$05),D         ; 940F  FD CB 05 8A
        RES 1,(IY-$05),D         ; 9413  FD CB FB 8A
        ADC A,E                  ; 9417  8B
        DEC B                    ; 9418  05
        INC (HL)                 ; 9419  34
        LD (DE),A                ; 941A  12
        RES 1,E                  ; 941B  CB 8B
        DB $ED,$8B               ; 941D  ED 8B  invalid ED opcode
        DEC B                    ; 941F  05
        INC (HL)                 ; 9420  34
        LD (DE),A                ; 9421  12
        DB $DD,$8B               ; 9422  DD 8B  ADC A,E (non-standard encoding)
        DEC B                    ; 9424  05
        INC (HL)                 ; 9425  34
        LD (DE),A                ; 9426  12
        RES 1,(IX+$05),E         ; 9427  DD CB 05 8B
        RES 1,(IX-$05),E         ; 942B  DD CB FB 8B
        DB $FD,$8B               ; 942F  FD 8B  ADC A,E (non-standard encoding)
        DEC B                    ; 9431  05
        INC (HL)                 ; 9432  34
        LD (DE),A                ; 9433  12
        RES 1,(IY+$05),E         ; 9434  FD CB 05 8B
        RES 1,(IY-$05),E         ; 9438  FD CB FB 8B
        ADC A,H                  ; 943C  8C
        DEC B                    ; 943D  05
        INC (HL)                 ; 943E  34
        LD (DE),A                ; 943F  12
        RES 1,H                  ; 9440  CB 8C
        DB $ED,$8C               ; 9442  ED 8C  invalid ED opcode
        DEC B                    ; 9444  05
        INC (HL)                 ; 9445  34
        LD (DE),A                ; 9446  12
        ADC A,IXH                ; 9447  DD 8C
        DEC B                    ; 9449  05
        INC (HL)                 ; 944A  34
        LD (DE),A                ; 944B  12
        RES 1,(IX+$05),H         ; 944C  DD CB 05 8C
        RES 1,(IX-$05),H         ; 9450  DD CB FB 8C
        ADC A,IYH                ; 9454  FD 8C
        DEC B                    ; 9456  05
        INC (HL)                 ; 9457  34
        LD (DE),A                ; 9458  12
        RES 1,(IY+$05),H         ; 9459  FD CB 05 8C
        RES 1,(IY-$05),H         ; 945D  FD CB FB 8C
        ADC A,L                  ; 9461  8D
        DEC B                    ; 9462  05
        INC (HL)                 ; 9463  34
        LD (DE),A                ; 9464  12
        RES 1,L                  ; 9465  CB 8D
        DB $ED,$8D               ; 9467  ED 8D  invalid ED opcode
        DEC B                    ; 9469  05
        INC (HL)                 ; 946A  34
        LD (DE),A                ; 946B  12
        ADC A,IXL                ; 946C  DD 8D
        DEC B                    ; 946E  05
        INC (HL)                 ; 946F  34
        LD (DE),A                ; 9470  12
        RES 1,(IX+$05),L         ; 9471  DD CB 05 8D
        RES 1,(IX-$05),L         ; 9475  DD CB FB 8D
        ADC A,IYL                ; 9479  FD 8D
        DEC B                    ; 947B  05
        INC (HL)                 ; 947C  34
        LD (DE),A                ; 947D  12
        RES 1,(IY+$05),L         ; 947E  FD CB 05 8D
        RES 1,(IY-$05),L         ; 9482  FD CB FB 8D
        ADC A,(HL)               ; 9486  8E
        DEC B                    ; 9487  05
        INC (HL)                 ; 9488  34
        LD (DE),A                ; 9489  12
        RES 1,(HL)               ; 948A  CB 8E
        DB $ED,$8E               ; 948C  ED 8E  invalid ED opcode
        DEC B                    ; 948E  05
        INC (HL)                 ; 948F  34
        LD (DE),A                ; 9490  12
        ADC A,(IX+$05)           ; 9491  DD 8E 05
        INC (HL)                 ; 9494  34
        LD (DE),A                ; 9495  12
        RES 1,(IX+$05)           ; 9496  DD CB 05 8E
        RES 1,(IX-$05)           ; 949A  DD CB FB 8E
        ADC A,(IY+$05)           ; 949E  FD 8E 05
        INC (HL)                 ; 94A1  34
        LD (DE),A                ; 94A2  12
        RES 1,(IY+$05)           ; 94A3  FD CB 05 8E
        RES 1,(IY-$05)           ; 94A7  FD CB FB 8E
        ADC A,A                  ; 94AB  8F
        DEC B                    ; 94AC  05
        INC (HL)                 ; 94AD  34
        LD (DE),A                ; 94AE  12
        RES 1,A                  ; 94AF  CB 8F
        DB $ED,$8F               ; 94B1  ED 8F  invalid ED opcode
        DEC B                    ; 94B3  05
        INC (HL)                 ; 94B4  34
        LD (DE),A                ; 94B5  12
        DB $DD,$8F               ; 94B6  DD 8F  ADC A,A (non-standard encoding)
        DEC B                    ; 94B8  05
        INC (HL)                 ; 94B9  34
        LD (DE),A                ; 94BA  12
        RES 1,(IX+$05),A         ; 94BB  DD CB 05 8F
        RES 1,(IX-$05),A         ; 94BF  DD CB FB 8F
        DB $FD,$8F               ; 94C3  FD 8F  ADC A,A (non-standard encoding)
        DEC B                    ; 94C5  05
        INC (HL)                 ; 94C6  34
        LD (DE),A                ; 94C7  12
        RES 1,(IY+$05),A         ; 94C8  FD CB 05 8F
        RES 1,(IY-$05),A         ; 94CC  FD CB FB 8F
        SUB B                    ; 94D0  90
        DEC B                    ; 94D1  05
        INC (HL)                 ; 94D2  34
        LD (DE),A                ; 94D3  12
        RES 2,B                  ; 94D4  CB 90
        DB $ED,$90               ; 94D6  ED 90  invalid ED opcode
        DEC B                    ; 94D8  05
        INC (HL)                 ; 94D9  34
        LD (DE),A                ; 94DA  12
        DB $DD,$90               ; 94DB  DD 90  SUB B (non-standard encoding)
        DEC B                    ; 94DD  05
        INC (HL)                 ; 94DE  34
        LD (DE),A                ; 94DF  12
        RES 2,(IX+$05),B         ; 94E0  DD CB 05 90
        RES 2,(IX-$05),B         ; 94E4  DD CB FB 90
        DB $FD,$90               ; 94E8  FD 90  SUB B (non-standard encoding)
        DEC B                    ; 94EA  05
        INC (HL)                 ; 94EB  34
        LD (DE),A                ; 94EC  12
        RES 2,(IY+$05),B         ; 94ED  FD CB 05 90
        RES 2,(IY-$05),B         ; 94F1  FD CB FB 90
        SUB C                    ; 94F5  91
        DEC B                    ; 94F6  05
        INC (HL)                 ; 94F7  34
        LD (DE),A                ; 94F8  12
        RES 2,C                  ; 94F9  CB 91
        DB $ED,$91               ; 94FB  ED 91  invalid ED opcode
        DEC B                    ; 94FD  05
        INC (HL)                 ; 94FE  34
        LD (DE),A                ; 94FF  12
        DB $DD,$91               ; 9500  DD 91  SUB C (non-standard encoding)
        DEC B                    ; 9502  05
        INC (HL)                 ; 9503  34
        LD (DE),A                ; 9504  12
        RES 2,(IX+$05),C         ; 9505  DD CB 05 91
        RES 2,(IX-$05),C         ; 9509  DD CB FB 91
        DB $FD,$91               ; 950D  FD 91  SUB C (non-standard encoding)
        DEC B                    ; 950F  05
        INC (HL)                 ; 9510  34
        LD (DE),A                ; 9511  12
        RES 2,(IY+$05),C         ; 9512  FD CB 05 91
        RES 2,(IY-$05),C         ; 9516  FD CB FB 91
        SUB D                    ; 951A  92
        DEC B                    ; 951B  05
        INC (HL)                 ; 951C  34
        LD (DE),A                ; 951D  12
        RES 2,D                  ; 951E  CB 92
        DB $ED,$92               ; 9520  ED 92  invalid ED opcode
        DEC B                    ; 9522  05
        INC (HL)                 ; 9523  34
        LD (DE),A                ; 9524  12
        DB $DD,$92               ; 9525  DD 92  SUB D (non-standard encoding)
        DEC B                    ; 9527  05
        INC (HL)                 ; 9528  34
        LD (DE),A                ; 9529  12
        RES 2,(IX+$05),D         ; 952A  DD CB 05 92
        RES 2,(IX-$05),D         ; 952E  DD CB FB 92
        DB $FD,$92               ; 9532  FD 92  SUB D (non-standard encoding)
        DEC B                    ; 9534  05
        INC (HL)                 ; 9535  34
        LD (DE),A                ; 9536  12
        RES 2,(IY+$05),D         ; 9537  FD CB 05 92
        RES 2,(IY-$05),D         ; 953B  FD CB FB 92
        SUB E                    ; 953F  93
        DEC B                    ; 9540  05
        INC (HL)                 ; 9541  34
        LD (DE),A                ; 9542  12
        RES 2,E                  ; 9543  CB 93
        DB $ED,$93               ; 9545  ED 93  invalid ED opcode
        DEC B                    ; 9547  05
        INC (HL)                 ; 9548  34
        LD (DE),A                ; 9549  12
        DB $DD,$93               ; 954A  DD 93  SUB E (non-standard encoding)
        DEC B                    ; 954C  05
        INC (HL)                 ; 954D  34
        LD (DE),A                ; 954E  12
        RES 2,(IX+$05),E         ; 954F  DD CB 05 93
        RES 2,(IX-$05),E         ; 9553  DD CB FB 93
        DB $FD,$93               ; 9557  FD 93  SUB E (non-standard encoding)
        DEC B                    ; 9559  05
        INC (HL)                 ; 955A  34
        LD (DE),A                ; 955B  12
        RES 2,(IY+$05),E         ; 955C  FD CB 05 93
        RES 2,(IY-$05),E         ; 9560  FD CB FB 93
        SUB H                    ; 9564  94
        DEC B                    ; 9565  05
        INC (HL)                 ; 9566  34
        LD (DE),A                ; 9567  12
        RES 2,H                  ; 9568  CB 94
        DB $ED,$94               ; 956A  ED 94  invalid ED opcode
        DEC B                    ; 956C  05
        INC (HL)                 ; 956D  34
        LD (DE),A                ; 956E  12
        SUB IXH                  ; 956F  DD 94
        DEC B                    ; 9571  05
        INC (HL)                 ; 9572  34
        LD (DE),A                ; 9573  12
        RES 2,(IX+$05),H         ; 9574  DD CB 05 94
        RES 2,(IX-$05),H         ; 9578  DD CB FB 94
        SUB IYH                  ; 957C  FD 94
        DEC B                    ; 957E  05
        INC (HL)                 ; 957F  34
        LD (DE),A                ; 9580  12
        RES 2,(IY+$05),H         ; 9581  FD CB 05 94
        RES 2,(IY-$05),H         ; 9585  FD CB FB 94
        SUB L                    ; 9589  95
        DEC B                    ; 958A  05
        INC (HL)                 ; 958B  34
        LD (DE),A                ; 958C  12
        RES 2,L                  ; 958D  CB 95
        DB $ED,$95               ; 958F  ED 95  invalid ED opcode
        DEC B                    ; 9591  05
        INC (HL)                 ; 9592  34
        LD (DE),A                ; 9593  12
        SUB IXL                  ; 9594  DD 95
        DEC B                    ; 9596  05
        INC (HL)                 ; 9597  34
        LD (DE),A                ; 9598  12
        RES 2,(IX+$05),L         ; 9599  DD CB 05 95
        RES 2,(IX-$05),L         ; 959D  DD CB FB 95
        SUB IYL                  ; 95A1  FD 95
        DEC B                    ; 95A3  05
        INC (HL)                 ; 95A4  34
        LD (DE),A                ; 95A5  12
        RES 2,(IY+$05),L         ; 95A6  FD CB 05 95
        RES 2,(IY-$05),L         ; 95AA  FD CB FB 95
        SUB (HL)                 ; 95AE  96
        DEC B                    ; 95AF  05
        INC (HL)                 ; 95B0  34
        LD (DE),A                ; 95B1  12
        RES 2,(HL)               ; 95B2  CB 96
        DB $ED,$96               ; 95B4  ED 96  invalid ED opcode
        DEC B                    ; 95B6  05
        INC (HL)                 ; 95B7  34
        LD (DE),A                ; 95B8  12
        SUB (IX+$05)             ; 95B9  DD 96 05
        INC (HL)                 ; 95BC  34
        LD (DE),A                ; 95BD  12
        RES 2,(IX+$05)           ; 95BE  DD CB 05 96
        RES 2,(IX-$05)           ; 95C2  DD CB FB 96
        SUB (IY+$05)             ; 95C6  FD 96 05
        INC (HL)                 ; 95C9  34
        LD (DE),A                ; 95CA  12
        RES 2,(IY+$05)           ; 95CB  FD CB 05 96
        RES 2,(IY-$05)           ; 95CF  FD CB FB 96
        SUB A                    ; 95D3  97
        DEC B                    ; 95D4  05
        INC (HL)                 ; 95D5  34
        LD (DE),A                ; 95D6  12
        RES 2,A                  ; 95D7  CB 97
        DB $ED,$97               ; 95D9  ED 97  invalid ED opcode
        DEC B                    ; 95DB  05
        INC (HL)                 ; 95DC  34
        LD (DE),A                ; 95DD  12
        DB $DD,$97               ; 95DE  DD 97  SUB A (non-standard encoding)
        DEC B                    ; 95E0  05
        INC (HL)                 ; 95E1  34
        LD (DE),A                ; 95E2  12
        RES 2,(IX+$05),A         ; 95E3  DD CB 05 97
        RES 2,(IX-$05),A         ; 95E7  DD CB FB 97
        DB $FD,$97               ; 95EB  FD 97  SUB A (non-standard encoding)
        DEC B                    ; 95ED  05
        INC (HL)                 ; 95EE  34
        LD (DE),A                ; 95EF  12
        RES 2,(IY+$05),A         ; 95F0  FD CB 05 97
        RES 2,(IY-$05),A         ; 95F4  FD CB FB 97
        SBC A,B                  ; 95F8  98
        DEC B                    ; 95F9  05
        INC (HL)                 ; 95FA  34
        LD (DE),A                ; 95FB  12
        RES 3,B                  ; 95FC  CB 98
        DB $ED,$98               ; 95FE  ED 98  invalid ED opcode
        DEC B                    ; 9600  05
        INC (HL)                 ; 9601  34
        LD (DE),A                ; 9602  12
        DB $DD,$98               ; 9603  DD 98  SBC A,B (non-standard encoding)
        DEC B                    ; 9605  05
        INC (HL)                 ; 9606  34
        LD (DE),A                ; 9607  12
        RES 3,(IX+$05),B         ; 9608  DD CB 05 98
        RES 3,(IX-$05),B         ; 960C  DD CB FB 98
        DB $FD,$98               ; 9610  FD 98  SBC A,B (non-standard encoding)
        DEC B                    ; 9612  05
        INC (HL)                 ; 9613  34
        LD (DE),A                ; 9614  12
        RES 3,(IY+$05),B         ; 9615  FD CB 05 98
        RES 3,(IY-$05),B         ; 9619  FD CB FB 98
        SBC A,C                  ; 961D  99
        DEC B                    ; 961E  05
        INC (HL)                 ; 961F  34
        LD (DE),A                ; 9620  12
        RES 3,C                  ; 9621  CB 99
        DB $ED,$99               ; 9623  ED 99  invalid ED opcode
        DEC B                    ; 9625  05
        INC (HL)                 ; 9626  34
        LD (DE),A                ; 9627  12
        DB $DD,$99               ; 9628  DD 99  SBC A,C (non-standard encoding)
        DEC B                    ; 962A  05
        INC (HL)                 ; 962B  34
        LD (DE),A                ; 962C  12
        RES 3,(IX+$05),C         ; 962D  DD CB 05 99
        RES 3,(IX-$05),C         ; 9631  DD CB FB 99
        DB $FD,$99               ; 9635  FD 99  SBC A,C (non-standard encoding)
        DEC B                    ; 9637  05
        INC (HL)                 ; 9638  34
        LD (DE),A                ; 9639  12
        RES 3,(IY+$05),C         ; 963A  FD CB 05 99
        RES 3,(IY-$05),C         ; 963E  FD CB FB 99
        SBC A,D                  ; 9642  9A
        DEC B                    ; 9643  05
        INC (HL)                 ; 9644  34
        LD (DE),A                ; 9645  12
        RES 3,D                  ; 9646  CB 9A
        DB $ED,$9A               ; 9648  ED 9A  invalid ED opcode
        DEC B                    ; 964A  05
        INC (HL)                 ; 964B  34
        LD (DE),A                ; 964C  12
        DB $DD,$9A               ; 964D  DD 9A  SBC A,D (non-standard encoding)
        DEC B                    ; 964F  05
        INC (HL)                 ; 9650  34
        LD (DE),A                ; 9651  12
        RES 3,(IX+$05),D         ; 9652  DD CB 05 9A
        RES 3,(IX-$05),D         ; 9656  DD CB FB 9A
        DB $FD,$9A               ; 965A  FD 9A  SBC A,D (non-standard encoding)
        DEC B                    ; 965C  05
        INC (HL)                 ; 965D  34
        LD (DE),A                ; 965E  12
        RES 3,(IY+$05),D         ; 965F  FD CB 05 9A
        RES 3,(IY-$05),D         ; 9663  FD CB FB 9A
        SBC A,E                  ; 9667  9B
        DEC B                    ; 9668  05
        INC (HL)                 ; 9669  34
        LD (DE),A                ; 966A  12
        RES 3,E                  ; 966B  CB 9B
        DB $ED,$9B               ; 966D  ED 9B  invalid ED opcode
        DEC B                    ; 966F  05
        INC (HL)                 ; 9670  34
        LD (DE),A                ; 9671  12
        DB $DD,$9B               ; 9672  DD 9B  SBC A,E (non-standard encoding)
        DEC B                    ; 9674  05
        INC (HL)                 ; 9675  34
        LD (DE),A                ; 9676  12
        RES 3,(IX+$05),E         ; 9677  DD CB 05 9B
        RES 3,(IX-$05),E         ; 967B  DD CB FB 9B
        DB $FD,$9B               ; 967F  FD 9B  SBC A,E (non-standard encoding)
        DEC B                    ; 9681  05
        INC (HL)                 ; 9682  34
        LD (DE),A                ; 9683  12
        RES 3,(IY+$05),E         ; 9684  FD CB 05 9B
        RES 3,(IY-$05),E         ; 9688  FD CB FB 9B
        SBC A,H                  ; 968C  9C
        DEC B                    ; 968D  05
        INC (HL)                 ; 968E  34
        LD (DE),A                ; 968F  12
        RES 3,H                  ; 9690  CB 9C
        DB $ED,$9C               ; 9692  ED 9C  invalid ED opcode
        DEC B                    ; 9694  05
        INC (HL)                 ; 9695  34
        LD (DE),A                ; 9696  12
        SBC A,IXH                ; 9697  DD 9C
        DEC B                    ; 9699  05
        INC (HL)                 ; 969A  34
        LD (DE),A                ; 969B  12
        RES 3,(IX+$05),H         ; 969C  DD CB 05 9C
        RES 3,(IX-$05),H         ; 96A0  DD CB FB 9C
        SBC A,IYH                ; 96A4  FD 9C
        DEC B                    ; 96A6  05
        INC (HL)                 ; 96A7  34
        LD (DE),A                ; 96A8  12
        RES 3,(IY+$05),H         ; 96A9  FD CB 05 9C
        RES 3,(IY-$05),H         ; 96AD  FD CB FB 9C
        SBC A,L                  ; 96B1  9D
        DEC B                    ; 96B2  05
        INC (HL)                 ; 96B3  34
        LD (DE),A                ; 96B4  12
        RES 3,L                  ; 96B5  CB 9D
        DB $ED,$9D               ; 96B7  ED 9D  invalid ED opcode
        DEC B                    ; 96B9  05
        INC (HL)                 ; 96BA  34
        LD (DE),A                ; 96BB  12
        SBC A,IXL                ; 96BC  DD 9D
        DEC B                    ; 96BE  05
        INC (HL)                 ; 96BF  34
        LD (DE),A                ; 96C0  12
        RES 3,(IX+$05),L         ; 96C1  DD CB 05 9D
        RES 3,(IX-$05),L         ; 96C5  DD CB FB 9D
        SBC A,IYL                ; 96C9  FD 9D
        DEC B                    ; 96CB  05
        INC (HL)                 ; 96CC  34
        LD (DE),A                ; 96CD  12
        RES 3,(IY+$05),L         ; 96CE  FD CB 05 9D
        RES 3,(IY-$05),L         ; 96D2  FD CB FB 9D
        SBC A,(HL)               ; 96D6  9E
        DEC B                    ; 96D7  05
        INC (HL)                 ; 96D8  34
        LD (DE),A                ; 96D9  12
        RES 3,(HL)               ; 96DA  CB 9E
        DB $ED,$9E               ; 96DC  ED 9E  invalid ED opcode
        DEC B                    ; 96DE  05
        INC (HL)                 ; 96DF  34
        LD (DE),A                ; 96E0  12
        SBC A,(IX+$05)           ; 96E1  DD 9E 05
        INC (HL)                 ; 96E4  34
        LD (DE),A                ; 96E5  12
        RES 3,(IX+$05)           ; 96E6  DD CB 05 9E
        RES 3,(IX-$05)           ; 96EA  DD CB FB 9E
        SBC A,(IY+$05)           ; 96EE  FD 9E 05
        INC (HL)                 ; 96F1  34
        LD (DE),A                ; 96F2  12
        RES 3,(IY+$05)           ; 96F3  FD CB 05 9E
        RES 3,(IY-$05)           ; 96F7  FD CB FB 9E
        SBC A,A                  ; 96FB  9F
        DEC B                    ; 96FC  05
        INC (HL)                 ; 96FD  34
        LD (DE),A                ; 96FE  12
        RES 3,A                  ; 96FF  CB 9F
        DB $ED,$9F               ; 9701  ED 9F  invalid ED opcode
        DEC B                    ; 9703  05
        INC (HL)                 ; 9704  34
        LD (DE),A                ; 9705  12
        DB $DD,$9F               ; 9706  DD 9F  SBC A,A (non-standard encoding)
        DEC B                    ; 9708  05
        INC (HL)                 ; 9709  34
        LD (DE),A                ; 970A  12
        RES 3,(IX+$05),A         ; 970B  DD CB 05 9F
        RES 3,(IX-$05),A         ; 970F  DD CB FB 9F
        DB $FD,$9F               ; 9713  FD 9F  SBC A,A (non-standard encoding)
        DEC B                    ; 9715  05
        INC (HL)                 ; 9716  34
        LD (DE),A                ; 9717  12
        RES 3,(IY+$05),A         ; 9718  FD CB 05 9F
        RES 3,(IY-$05),A         ; 971C  FD CB FB 9F
        AND B                    ; 9720  A0
        DEC B                    ; 9721  05
        INC (HL)                 ; 9722  34
        LD (DE),A                ; 9723  12
        RES 4,B                  ; 9724  CB A0
        LDI                      ; 9726  ED A0
        DEC B                    ; 9728  05
        INC (HL)                 ; 9729  34
        LD (DE),A                ; 972A  12
        DB $DD,$A0               ; 972B  DD A0  AND B (non-standard encoding)
        DEC B                    ; 972D  05
        INC (HL)                 ; 972E  34
        LD (DE),A                ; 972F  12
        RES 4,(IX+$05),B         ; 9730  DD CB 05 A0
        RES 4,(IX-$05),B         ; 9734  DD CB FB A0
        DB $FD,$A0               ; 9738  FD A0  AND B (non-standard encoding)
        DEC B                    ; 973A  05
        INC (HL)                 ; 973B  34
        LD (DE),A                ; 973C  12
        RES 4,(IY+$05),B         ; 973D  FD CB 05 A0
        RES 4,(IY-$05),B         ; 9741  FD CB FB A0
        AND C                    ; 9745  A1
        DEC B                    ; 9746  05
        INC (HL)                 ; 9747  34
        LD (DE),A                ; 9748  12
        RES 4,C                  ; 9749  CB A1
        CPI                      ; 974B  ED A1
        DEC B                    ; 974D  05
        INC (HL)                 ; 974E  34
        LD (DE),A                ; 974F  12
        DB $DD,$A1               ; 9750  DD A1  AND C (non-standard encoding)
        DEC B                    ; 9752  05
        INC (HL)                 ; 9753  34
        LD (DE),A                ; 9754  12
        RES 4,(IX+$05),C         ; 9755  DD CB 05 A1
        RES 4,(IX-$05),C         ; 9759  DD CB FB A1
        DB $FD,$A1               ; 975D  FD A1  AND C (non-standard encoding)
        DEC B                    ; 975F  05
        INC (HL)                 ; 9760  34
        LD (DE),A                ; 9761  12
        RES 4,(IY+$05),C         ; 9762  FD CB 05 A1
        RES 4,(IY-$05),C         ; 9766  FD CB FB A1
        AND D                    ; 976A  A2
        DEC B                    ; 976B  05
        INC (HL)                 ; 976C  34
        LD (DE),A                ; 976D  12
        RES 4,D                  ; 976E  CB A2
        INI                      ; 9770  ED A2
        DEC B                    ; 9772  05
        INC (HL)                 ; 9773  34
        LD (DE),A                ; 9774  12
        DB $DD,$A2               ; 9775  DD A2  AND D (non-standard encoding)
        DEC B                    ; 9777  05
        INC (HL)                 ; 9778  34
        LD (DE),A                ; 9779  12
        RES 4,(IX+$05),D         ; 977A  DD CB 05 A2
        RES 4,(IX-$05),D         ; 977E  DD CB FB A2
        DB $FD,$A2               ; 9782  FD A2  AND D (non-standard encoding)
        DEC B                    ; 9784  05
        INC (HL)                 ; 9785  34
        LD (DE),A                ; 9786  12
        RES 4,(IY+$05),D         ; 9787  FD CB 05 A2
        RES 4,(IY-$05),D         ; 978B  FD CB FB A2
        AND E                    ; 978F  A3
        DEC B                    ; 9790  05
        INC (HL)                 ; 9791  34
        LD (DE),A                ; 9792  12
        RES 4,E                  ; 9793  CB A3
        OUTI                     ; 9795  ED A3
        DEC B                    ; 9797  05
        INC (HL)                 ; 9798  34
        LD (DE),A                ; 9799  12
        DB $DD,$A3               ; 979A  DD A3  AND E (non-standard encoding)
        DEC B                    ; 979C  05
        INC (HL)                 ; 979D  34
        LD (DE),A                ; 979E  12
        RES 4,(IX+$05),E         ; 979F  DD CB 05 A3
        RES 4,(IX-$05),E         ; 97A3  DD CB FB A3
        DB $FD,$A3               ; 97A7  FD A3  AND E (non-standard encoding)
        DEC B                    ; 97A9  05
        INC (HL)                 ; 97AA  34
        LD (DE),A                ; 97AB  12
        RES 4,(IY+$05),E         ; 97AC  FD CB 05 A3
        RES 4,(IY-$05),E         ; 97B0  FD CB FB A3
        AND H                    ; 97B4  A4
        DEC B                    ; 97B5  05
        INC (HL)                 ; 97B6  34
        LD (DE),A                ; 97B7  12
        RES 4,H                  ; 97B8  CB A4
        DB $ED,$A4               ; 97BA  ED A4  invalid ED opcode
        DEC B                    ; 97BC  05
        INC (HL)                 ; 97BD  34
        LD (DE),A                ; 97BE  12
        AND IXH                  ; 97BF  DD A4
        DEC B                    ; 97C1  05
        INC (HL)                 ; 97C2  34
        LD (DE),A                ; 97C3  12
        RES 4,(IX+$05),H         ; 97C4  DD CB 05 A4
        RES 4,(IX-$05),H         ; 97C8  DD CB FB A4
        AND IYH                  ; 97CC  FD A4
        DEC B                    ; 97CE  05
        INC (HL)                 ; 97CF  34
        LD (DE),A                ; 97D0  12
        RES 4,(IY+$05),H         ; 97D1  FD CB 05 A4
        RES 4,(IY-$05),H         ; 97D5  FD CB FB A4
        AND L                    ; 97D9  A5
        DEC B                    ; 97DA  05
        INC (HL)                 ; 97DB  34
        LD (DE),A                ; 97DC  12
        RES 4,L                  ; 97DD  CB A5
        DB $ED,$A5               ; 97DF  ED A5  invalid ED opcode
        DEC B                    ; 97E1  05
        INC (HL)                 ; 97E2  34
        LD (DE),A                ; 97E3  12
        AND IXL                  ; 97E4  DD A5
        DEC B                    ; 97E6  05
        INC (HL)                 ; 97E7  34
        LD (DE),A                ; 97E8  12
        RES 4,(IX+$05),L         ; 97E9  DD CB 05 A5
        RES 4,(IX-$05),L         ; 97ED  DD CB FB A5
        AND IYL                  ; 97F1  FD A5
        DEC B                    ; 97F3  05
        INC (HL)                 ; 97F4  34
        LD (DE),A                ; 97F5  12
        RES 4,(IY+$05),L         ; 97F6  FD CB 05 A5
        RES 4,(IY-$05),L         ; 97FA  FD CB FB A5
        AND (HL)                 ; 97FE  A6
        DEC B                    ; 97FF  05
        INC (HL)                 ; 9800  34
        LD (DE),A                ; 9801  12
        RES 4,(HL)               ; 9802  CB A6
        DB $ED,$A6               ; 9804  ED A6  invalid ED opcode
        DEC B                    ; 9806  05
        INC (HL)                 ; 9807  34
        LD (DE),A                ; 9808  12
        AND (IX+$05)             ; 9809  DD A6 05
        INC (HL)                 ; 980C  34
        LD (DE),A                ; 980D  12
        RES 4,(IX+$05)           ; 980E  DD CB 05 A6
        RES 4,(IX-$05)           ; 9812  DD CB FB A6
        AND (IY+$05)             ; 9816  FD A6 05
        INC (HL)                 ; 9819  34
        LD (DE),A                ; 981A  12
        RES 4,(IY+$05)           ; 981B  FD CB 05 A6
        RES 4,(IY-$05)           ; 981F  FD CB FB A6
        AND A                    ; 9823  A7
        DEC B                    ; 9824  05
        INC (HL)                 ; 9825  34
        LD (DE),A                ; 9826  12
        RES 4,A                  ; 9827  CB A7
        DB $ED,$A7               ; 9829  ED A7  invalid ED opcode
        DEC B                    ; 982B  05
        INC (HL)                 ; 982C  34
        LD (DE),A                ; 982D  12
        DB $DD,$A7               ; 982E  DD A7  AND A (non-standard encoding)
        DEC B                    ; 9830  05
        INC (HL)                 ; 9831  34
        LD (DE),A                ; 9832  12
        RES 4,(IX+$05),A         ; 9833  DD CB 05 A7
        RES 4,(IX-$05),A         ; 9837  DD CB FB A7
        DB $FD,$A7               ; 983B  FD A7  AND A (non-standard encoding)
        DEC B                    ; 983D  05
        INC (HL)                 ; 983E  34
        LD (DE),A                ; 983F  12
        RES 4,(IY+$05),A         ; 9840  FD CB 05 A7
        RES 4,(IY-$05),A         ; 9844  FD CB FB A7
        XOR B                    ; 9848  A8
        DEC B                    ; 9849  05
        INC (HL)                 ; 984A  34
        LD (DE),A                ; 984B  12
        RES 5,B                  ; 984C  CB A8
        LDD                      ; 984E  ED A8
        DEC B                    ; 9850  05
        INC (HL)                 ; 9851  34
        LD (DE),A                ; 9852  12
        DB $DD,$A8               ; 9853  DD A8  XOR B (non-standard encoding)
        DEC B                    ; 9855  05
        INC (HL)                 ; 9856  34
        LD (DE),A                ; 9857  12
        RES 5,(IX+$05),B         ; 9858  DD CB 05 A8
        RES 5,(IX-$05),B         ; 985C  DD CB FB A8
        DB $FD,$A8               ; 9860  FD A8  XOR B (non-standard encoding)
        DEC B                    ; 9862  05
        INC (HL)                 ; 9863  34
        LD (DE),A                ; 9864  12
        RES 5,(IY+$05),B         ; 9865  FD CB 05 A8
        RES 5,(IY-$05),B         ; 9869  FD CB FB A8
        XOR C                    ; 986D  A9
        DEC B                    ; 986E  05
        INC (HL)                 ; 986F  34
        LD (DE),A                ; 9870  12
        RES 5,C                  ; 9871  CB A9
        CPD                      ; 9873  ED A9
        DEC B                    ; 9875  05
        INC (HL)                 ; 9876  34
        LD (DE),A                ; 9877  12
        DB $DD,$A9               ; 9878  DD A9  XOR C (non-standard encoding)
        DEC B                    ; 987A  05
        INC (HL)                 ; 987B  34
        LD (DE),A                ; 987C  12
        RES 5,(IX+$05),C         ; 987D  DD CB 05 A9
        RES 5,(IX-$05),C         ; 9881  DD CB FB A9
        DB $FD,$A9               ; 9885  FD A9  XOR C (non-standard encoding)
        DEC B                    ; 9887  05
        INC (HL)                 ; 9888  34
        LD (DE),A                ; 9889  12
        RES 5,(IY+$05),C         ; 988A  FD CB 05 A9
        RES 5,(IY-$05),C         ; 988E  FD CB FB A9
        XOR D                    ; 9892  AA
        DEC B                    ; 9893  05
        INC (HL)                 ; 9894  34
        LD (DE),A                ; 9895  12
        RES 5,D                  ; 9896  CB AA
        IND                      ; 9898  ED AA
        DEC B                    ; 989A  05
        INC (HL)                 ; 989B  34
        LD (DE),A                ; 989C  12
        DB $DD,$AA               ; 989D  DD AA  XOR D (non-standard encoding)
        DEC B                    ; 989F  05
        INC (HL)                 ; 98A0  34
        LD (DE),A                ; 98A1  12
        RES 5,(IX+$05),D         ; 98A2  DD CB 05 AA
        RES 5,(IX-$05),D         ; 98A6  DD CB FB AA
        DB $FD,$AA               ; 98AA  FD AA  XOR D (non-standard encoding)
        DEC B                    ; 98AC  05
        INC (HL)                 ; 98AD  34
        LD (DE),A                ; 98AE  12
        RES 5,(IY+$05),D         ; 98AF  FD CB 05 AA
        RES 5,(IY-$05),D         ; 98B3  FD CB FB AA
        XOR E                    ; 98B7  AB
        DEC B                    ; 98B8  05
        INC (HL)                 ; 98B9  34
        LD (DE),A                ; 98BA  12
        RES 5,E                  ; 98BB  CB AB
        OUTD                     ; 98BD  ED AB
        DEC B                    ; 98BF  05
        INC (HL)                 ; 98C0  34
        LD (DE),A                ; 98C1  12
        DB $DD,$AB               ; 98C2  DD AB  XOR E (non-standard encoding)
        DEC B                    ; 98C4  05
        INC (HL)                 ; 98C5  34
        LD (DE),A                ; 98C6  12
        RES 5,(IX+$05),E         ; 98C7  DD CB 05 AB
        RES 5,(IX-$05),E         ; 98CB  DD CB FB AB
        DB $FD,$AB               ; 98CF  FD AB  XOR E (non-standard encoding)
        DEC B                    ; 98D1  05
        INC (HL)                 ; 98D2  34
        LD (DE),A                ; 98D3  12
        RES 5,(IY+$05),E         ; 98D4  FD CB 05 AB
        RES 5,(IY-$05),E         ; 98D8  FD CB FB AB
        XOR H                    ; 98DC  AC
        DEC B                    ; 98DD  05
        INC (HL)                 ; 98DE  34
        LD (DE),A                ; 98DF  12
        RES 5,H                  ; 98E0  CB AC
        DB $ED,$AC               ; 98E2  ED AC  invalid ED opcode
        DEC B                    ; 98E4  05
        INC (HL)                 ; 98E5  34
        LD (DE),A                ; 98E6  12
        XOR IXH                  ; 98E7  DD AC
        DEC B                    ; 98E9  05
        INC (HL)                 ; 98EA  34
        LD (DE),A                ; 98EB  12
        RES 5,(IX+$05),H         ; 98EC  DD CB 05 AC
        RES 5,(IX-$05),H         ; 98F0  DD CB FB AC
        XOR IYH                  ; 98F4  FD AC
        DEC B                    ; 98F6  05
        INC (HL)                 ; 98F7  34
        LD (DE),A                ; 98F8  12
        RES 5,(IY+$05),H         ; 98F9  FD CB 05 AC
        RES 5,(IY-$05),H         ; 98FD  FD CB FB AC
        XOR L                    ; 9901  AD
        DEC B                    ; 9902  05
        INC (HL)                 ; 9903  34
        LD (DE),A                ; 9904  12
        RES 5,L                  ; 9905  CB AD
        DB $ED,$AD               ; 9907  ED AD  invalid ED opcode
        DEC B                    ; 9909  05
        INC (HL)                 ; 990A  34
        LD (DE),A                ; 990B  12
        XOR IXL                  ; 990C  DD AD
        DEC B                    ; 990E  05
        INC (HL)                 ; 990F  34
        LD (DE),A                ; 9910  12
        RES 5,(IX+$05),L         ; 9911  DD CB 05 AD
        RES 5,(IX-$05),L         ; 9915  DD CB FB AD
        XOR IYL                  ; 9919  FD AD
        DEC B                    ; 991B  05
        INC (HL)                 ; 991C  34
        LD (DE),A                ; 991D  12
        RES 5,(IY+$05),L         ; 991E  FD CB 05 AD
        RES 5,(IY-$05),L         ; 9922  FD CB FB AD
        XOR (HL)                 ; 9926  AE
        DEC B                    ; 9927  05
        INC (HL)                 ; 9928  34
        LD (DE),A                ; 9929  12
        RES 5,(HL)               ; 992A  CB AE
        DB $ED,$AE               ; 992C  ED AE  invalid ED opcode
        DEC B                    ; 992E  05
        INC (HL)                 ; 992F  34
        LD (DE),A                ; 9930  12
        XOR (IX+$05)             ; 9931  DD AE 05
        INC (HL)                 ; 9934  34
        LD (DE),A                ; 9935  12
        RES 5,(IX+$05)           ; 9936  DD CB 05 AE
        RES 5,(IX-$05)           ; 993A  DD CB FB AE
        XOR (IY+$05)             ; 993E  FD AE 05
        INC (HL)                 ; 9941  34
        LD (DE),A                ; 9942  12
        RES 5,(IY+$05)           ; 9943  FD CB 05 AE
        RES 5,(IY-$05)           ; 9947  FD CB FB AE
        XOR A                    ; 994B  AF
        DEC B                    ; 994C  05
        INC (HL)                 ; 994D  34
        LD (DE),A                ; 994E  12
        RES 5,A                  ; 994F  CB AF
        DB $ED,$AF               ; 9951  ED AF  invalid ED opcode
        DEC B                    ; 9953  05
        INC (HL)                 ; 9954  34
        LD (DE),A                ; 9955  12
        DB $DD,$AF               ; 9956  DD AF  XOR A (non-standard encoding)
        DEC B                    ; 9958  05
        INC (HL)                 ; 9959  34
        LD (DE),A                ; 995A  12
        RES 5,(IX+$05),A         ; 995B  DD CB 05 AF
        RES 5,(IX-$05),A         ; 995F  DD CB FB AF
        DB $FD,$AF               ; 9963  FD AF  XOR A (non-standard encoding)
        DEC B                    ; 9965  05
        INC (HL)                 ; 9966  34
        LD (DE),A                ; 9967  12
        RES 5,(IY+$05),A         ; 9968  FD CB 05 AF
        RES 5,(IY-$05),A         ; 996C  FD CB FB AF
        OR B                     ; 9970  B0
        DEC B                    ; 9971  05
        INC (HL)                 ; 9972  34
        LD (DE),A                ; 9973  12
        RES 6,B                  ; 9974  CB B0
        LDIR                     ; 9976  ED B0
        DEC B                    ; 9978  05
        INC (HL)                 ; 9979  34
        LD (DE),A                ; 997A  12
        DB $DD,$B0               ; 997B  DD B0  OR B (non-standard encoding)
        DEC B                    ; 997D  05
        INC (HL)                 ; 997E  34
        LD (DE),A                ; 997F  12
        RES 6,(IX+$05),B         ; 9980  DD CB 05 B0
        RES 6,(IX-$05),B         ; 9984  DD CB FB B0
        DB $FD,$B0               ; 9988  FD B0  OR B (non-standard encoding)
        DEC B                    ; 998A  05
        INC (HL)                 ; 998B  34
        LD (DE),A                ; 998C  12
        RES 6,(IY+$05),B         ; 998D  FD CB 05 B0
        RES 6,(IY-$05),B         ; 9991  FD CB FB B0
        OR C                     ; 9995  B1
        DEC B                    ; 9996  05
        INC (HL)                 ; 9997  34
        LD (DE),A                ; 9998  12
        RES 6,C                  ; 9999  CB B1
        CPIR                     ; 999B  ED B1
        DEC B                    ; 999D  05
        INC (HL)                 ; 999E  34
        LD (DE),A                ; 999F  12
        DB $DD,$B1               ; 99A0  DD B1  OR C (non-standard encoding)
        DEC B                    ; 99A2  05
        INC (HL)                 ; 99A3  34
        LD (DE),A                ; 99A4  12
        RES 6,(IX+$05),C         ; 99A5  DD CB 05 B1
        RES 6,(IX-$05),C         ; 99A9  DD CB FB B1
        DB $FD,$B1               ; 99AD  FD B1  OR C (non-standard encoding)
        DEC B                    ; 99AF  05
        INC (HL)                 ; 99B0  34
        LD (DE),A                ; 99B1  12
        RES 6,(IY+$05),C         ; 99B2  FD CB 05 B1
        RES 6,(IY-$05),C         ; 99B6  FD CB FB B1
        OR D                     ; 99BA  B2
        DEC B                    ; 99BB  05
        INC (HL)                 ; 99BC  34
        LD (DE),A                ; 99BD  12
        RES 6,D                  ; 99BE  CB B2
        INIR                     ; 99C0  ED B2
        DEC B                    ; 99C2  05
        INC (HL)                 ; 99C3  34
        LD (DE),A                ; 99C4  12
        DB $DD,$B2               ; 99C5  DD B2  OR D (non-standard encoding)
        DEC B                    ; 99C7  05
        INC (HL)                 ; 99C8  34
        LD (DE),A                ; 99C9  12
        RES 6,(IX+$05),D         ; 99CA  DD CB 05 B2
        RES 6,(IX-$05),D         ; 99CE  DD CB FB B2
        DB $FD,$B2               ; 99D2  FD B2  OR D (non-standard encoding)
        DEC B                    ; 99D4  05
        INC (HL)                 ; 99D5  34
        LD (DE),A                ; 99D6  12
        RES 6,(IY+$05),D         ; 99D7  FD CB 05 B2
        RES 6,(IY-$05),D         ; 99DB  FD CB FB B2
        OR E                     ; 99DF  B3
        DEC B                    ; 99E0  05
        INC (HL)                 ; 99E1  34
        LD (DE),A                ; 99E2  12
        RES 6,E                  ; 99E3  CB B3
        OTIR                     ; 99E5  ED B3
        DEC B                    ; 99E7  05
        INC (HL)                 ; 99E8  34
        LD (DE),A                ; 99E9  12
        DB $DD,$B3               ; 99EA  DD B3  OR E (non-standard encoding)
        DEC B                    ; 99EC  05
        INC (HL)                 ; 99ED  34
        LD (DE),A                ; 99EE  12
        RES 6,(IX+$05),E         ; 99EF  DD CB 05 B3
        RES 6,(IX-$05),E         ; 99F3  DD CB FB B3
        DB $FD,$B3               ; 99F7  FD B3  OR E (non-standard encoding)
        DEC B                    ; 99F9  05
        INC (HL)                 ; 99FA  34
        LD (DE),A                ; 99FB  12
        RES 6,(IY+$05),E         ; 99FC  FD CB 05 B3
        RES 6,(IY-$05),E         ; 9A00  FD CB FB B3
        OR H                     ; 9A04  B4
        DEC B                    ; 9A05  05
        INC (HL)                 ; 9A06  34
        LD (DE),A                ; 9A07  12
        RES 6,H                  ; 9A08  CB B4
        DB $ED,$B4               ; 9A0A  ED B4  invalid ED opcode
        DEC B                    ; 9A0C  05
        INC (HL)                 ; 9A0D  34
        LD (DE),A                ; 9A0E  12
        OR IXH                   ; 9A0F  DD B4
        DEC B                    ; 9A11  05
        INC (HL)                 ; 9A12  34
        LD (DE),A                ; 9A13  12
        RES 6,(IX+$05),H         ; 9A14  DD CB 05 B4
        RES 6,(IX-$05),H         ; 9A18  DD CB FB B4
        OR IYH                   ; 9A1C  FD B4
        DEC B                    ; 9A1E  05
        INC (HL)                 ; 9A1F  34
        LD (DE),A                ; 9A20  12
        RES 6,(IY+$05),H         ; 9A21  FD CB 05 B4
        RES 6,(IY-$05),H         ; 9A25  FD CB FB B4
        OR L                     ; 9A29  B5
        DEC B                    ; 9A2A  05
        INC (HL)                 ; 9A2B  34
        LD (DE),A                ; 9A2C  12
        RES 6,L                  ; 9A2D  CB B5
        DB $ED,$B5               ; 9A2F  ED B5  invalid ED opcode
        DEC B                    ; 9A31  05
        INC (HL)                 ; 9A32  34
        LD (DE),A                ; 9A33  12
        OR IXL                   ; 9A34  DD B5
        DEC B                    ; 9A36  05
        INC (HL)                 ; 9A37  34
        LD (DE),A                ; 9A38  12
        RES 6,(IX+$05),L         ; 9A39  DD CB 05 B5
        RES 6,(IX-$05),L         ; 9A3D  DD CB FB B5
        OR IYL                   ; 9A41  FD B5
        DEC B                    ; 9A43  05
        INC (HL)                 ; 9A44  34
        LD (DE),A                ; 9A45  12
        RES 6,(IY+$05),L         ; 9A46  FD CB 05 B5
        RES 6,(IY-$05),L         ; 9A4A  FD CB FB B5
        OR (HL)                  ; 9A4E  B6
        DEC B                    ; 9A4F  05
        INC (HL)                 ; 9A50  34
        LD (DE),A                ; 9A51  12
        RES 6,(HL)               ; 9A52  CB B6
        DB $ED,$B6               ; 9A54  ED B6  invalid ED opcode
        DEC B                    ; 9A56  05
        INC (HL)                 ; 9A57  34
        LD (DE),A                ; 9A58  12
        OR (IX+$05)              ; 9A59  DD B6 05
        INC (HL)                 ; 9A5C  34
        LD (DE),A                ; 9A5D  12
        RES 6,(IX+$05)           ; 9A5E  DD CB 05 B6
        RES 6,(IX-$05)           ; 9A62  DD CB FB B6
        OR (IY+$05)              ; 9A66  FD B6 05
        INC (HL)                 ; 9A69  34
        LD (DE),A                ; 9A6A  12
        RES 6,(IY+$05)           ; 9A6B  FD CB 05 B6
        RES 6,(IY-$05)           ; 9A6F  FD CB FB B6
        OR A                     ; 9A73  B7
        DEC B                    ; 9A74  05
        INC (HL)                 ; 9A75  34
        LD (DE),A                ; 9A76  12
        RES 6,A                  ; 9A77  CB B7
        DB $ED,$B7               ; 9A79  ED B7  invalid ED opcode
        DEC B                    ; 9A7B  05
        INC (HL)                 ; 9A7C  34
        LD (DE),A                ; 9A7D  12
        DB $DD,$B7               ; 9A7E  DD B7  OR A (non-standard encoding)
        DEC B                    ; 9A80  05
        INC (HL)                 ; 9A81  34
        LD (DE),A                ; 9A82  12
        RES 6,(IX+$05),A         ; 9A83  DD CB 05 B7
        RES 6,(IX-$05),A         ; 9A87  DD CB FB B7
        DB $FD,$B7               ; 9A8B  FD B7  OR A (non-standard encoding)
        DEC B                    ; 9A8D  05
        INC (HL)                 ; 9A8E  34
        LD (DE),A                ; 9A8F  12
        RES 6,(IY+$05),A         ; 9A90  FD CB 05 B7
        RES 6,(IY-$05),A         ; 9A94  FD CB FB B7
        CP B                     ; 9A98  B8
        DEC B                    ; 9A99  05
        INC (HL)                 ; 9A9A  34
        LD (DE),A                ; 9A9B  12
        RES 7,B                  ; 9A9C  CB B8
        LDDR                     ; 9A9E  ED B8
        DEC B                    ; 9AA0  05
        INC (HL)                 ; 9AA1  34
        LD (DE),A                ; 9AA2  12
        DB $DD,$B8               ; 9AA3  DD B8  CP B (non-standard encoding)
        DEC B                    ; 9AA5  05
        INC (HL)                 ; 9AA6  34
        LD (DE),A                ; 9AA7  12
        RES 7,(IX+$05),B         ; 9AA8  DD CB 05 B8
        RES 7,(IX-$05),B         ; 9AAC  DD CB FB B8
        DB $FD,$B8               ; 9AB0  FD B8  CP B (non-standard encoding)
        DEC B                    ; 9AB2  05
        INC (HL)                 ; 9AB3  34
        LD (DE),A                ; 9AB4  12
        RES 7,(IY+$05),B         ; 9AB5  FD CB 05 B8
        RES 7,(IY-$05),B         ; 9AB9  FD CB FB B8
        CP C                     ; 9ABD  B9
        DEC B                    ; 9ABE  05
        INC (HL)                 ; 9ABF  34
        LD (DE),A                ; 9AC0  12
        RES 7,C                  ; 9AC1  CB B9
        CPDR                     ; 9AC3  ED B9
        DEC B                    ; 9AC5  05
        INC (HL)                 ; 9AC6  34
        LD (DE),A                ; 9AC7  12
        DB $DD,$B9               ; 9AC8  DD B9  CP C (non-standard encoding)
        DEC B                    ; 9ACA  05
        INC (HL)                 ; 9ACB  34
        LD (DE),A                ; 9ACC  12
        RES 7,(IX+$05),C         ; 9ACD  DD CB 05 B9
        RES 7,(IX-$05),C         ; 9AD1  DD CB FB B9
        DB $FD,$B9               ; 9AD5  FD B9  CP C (non-standard encoding)
        DEC B                    ; 9AD7  05
        INC (HL)                 ; 9AD8  34
        LD (DE),A                ; 9AD9  12
        RES 7,(IY+$05),C         ; 9ADA  FD CB 05 B9
        RES 7,(IY-$05),C         ; 9ADE  FD CB FB B9
        CP D                     ; 9AE2  BA
        DEC B                    ; 9AE3  05
        INC (HL)                 ; 9AE4  34
        LD (DE),A                ; 9AE5  12
        RES 7,D                  ; 9AE6  CB BA
        INDR                     ; 9AE8  ED BA
        DEC B                    ; 9AEA  05
        INC (HL)                 ; 9AEB  34
        LD (DE),A                ; 9AEC  12
        DB $DD,$BA               ; 9AED  DD BA  CP D (non-standard encoding)
        DEC B                    ; 9AEF  05
        INC (HL)                 ; 9AF0  34
        LD (DE),A                ; 9AF1  12
        RES 7,(IX+$05),D         ; 9AF2  DD CB 05 BA
        RES 7,(IX-$05),D         ; 9AF6  DD CB FB BA
        DB $FD,$BA               ; 9AFA  FD BA  CP D (non-standard encoding)
        DEC B                    ; 9AFC  05
        INC (HL)                 ; 9AFD  34
        LD (DE),A                ; 9AFE  12
        RES 7,(IY+$05),D         ; 9AFF  FD CB 05 BA
        RES 7,(IY-$05),D         ; 9B03  FD CB FB BA
        CP E                     ; 9B07  BB
        DEC B                    ; 9B08  05
        INC (HL)                 ; 9B09  34
        LD (DE),A                ; 9B0A  12
        RES 7,E                  ; 9B0B  CB BB
        OTDR                     ; 9B0D  ED BB
        DEC B                    ; 9B0F  05
        INC (HL)                 ; 9B10  34
        LD (DE),A                ; 9B11  12
        DB $DD,$BB               ; 9B12  DD BB  CP E (non-standard encoding)
        DEC B                    ; 9B14  05
        INC (HL)                 ; 9B15  34
        LD (DE),A                ; 9B16  12
        RES 7,(IX+$05),E         ; 9B17  DD CB 05 BB
        RES 7,(IX-$05),E         ; 9B1B  DD CB FB BB
        DB $FD,$BB               ; 9B1F  FD BB  CP E (non-standard encoding)
        DEC B                    ; 9B21  05
        INC (HL)                 ; 9B22  34
        LD (DE),A                ; 9B23  12
        RES 7,(IY+$05),E         ; 9B24  FD CB 05 BB
        RES 7,(IY-$05),E         ; 9B28  FD CB FB BB
        CP H                     ; 9B2C  BC
        DEC B                    ; 9B2D  05
        INC (HL)                 ; 9B2E  34
        LD (DE),A                ; 9B2F  12
        RES 7,H                  ; 9B30  CB BC
        DB $ED,$BC               ; 9B32  ED BC  invalid ED opcode
        DEC B                    ; 9B34  05
        INC (HL)                 ; 9B35  34
        LD (DE),A                ; 9B36  12
        CP IXH                   ; 9B37  DD BC
        DEC B                    ; 9B39  05
        INC (HL)                 ; 9B3A  34
        LD (DE),A                ; 9B3B  12
        RES 7,(IX+$05),H         ; 9B3C  DD CB 05 BC
        RES 7,(IX-$05),H         ; 9B40  DD CB FB BC
        CP IYH                   ; 9B44  FD BC
        DEC B                    ; 9B46  05
        INC (HL)                 ; 9B47  34
        LD (DE),A                ; 9B48  12
        RES 7,(IY+$05),H         ; 9B49  FD CB 05 BC
        RES 7,(IY-$05),H         ; 9B4D  FD CB FB BC
        CP L                     ; 9B51  BD
        DEC B                    ; 9B52  05
        INC (HL)                 ; 9B53  34
        LD (DE),A                ; 9B54  12
        RES 7,L                  ; 9B55  CB BD
        DB $ED,$BD               ; 9B57  ED BD  invalid ED opcode
        DEC B                    ; 9B59  05
        INC (HL)                 ; 9B5A  34
        LD (DE),A                ; 9B5B  12
        CP IXL                   ; 9B5C  DD BD
        DEC B                    ; 9B5E  05
        INC (HL)                 ; 9B5F  34
        LD (DE),A                ; 9B60  12
        RES 7,(IX+$05),L         ; 9B61  DD CB 05 BD
        RES 7,(IX-$05),L         ; 9B65  DD CB FB BD
        CP IYL                   ; 9B69  FD BD
        DEC B                    ; 9B6B  05
        INC (HL)                 ; 9B6C  34
        LD (DE),A                ; 9B6D  12
        RES 7,(IY+$05),L         ; 9B6E  FD CB 05 BD
        RES 7,(IY-$05),L         ; 9B72  FD CB FB BD
        CP (HL)                  ; 9B76  BE
        DEC B                    ; 9B77  05
        INC (HL)                 ; 9B78  34
        LD (DE),A                ; 9B79  12
        RES 7,(HL)               ; 9B7A  CB BE
        DB $ED,$BE               ; 9B7C  ED BE  invalid ED opcode
        DEC B                    ; 9B7E  05
        INC (HL)                 ; 9B7F  34
        LD (DE),A                ; 9B80  12
        CP (IX+$05)              ; 9B81  DD BE 05
        INC (HL)                 ; 9B84  34
        LD (DE),A                ; 9B85  12
        RES 7,(IX+$05)           ; 9B86  DD CB 05 BE
        RES 7,(IX-$05)           ; 9B8A  DD CB FB BE
        CP (IY+$05)              ; 9B8E  FD BE 05
        INC (HL)                 ; 9B91  34
        LD (DE),A                ; 9B92  12
        RES 7,(IY+$05)           ; 9B93  FD CB 05 BE
        RES 7,(IY-$05)           ; 9B97  FD CB FB BE
        CP A                     ; 9B9B  BF
        DEC B                    ; 9B9C  05
        INC (HL)                 ; 9B9D  34
        LD (DE),A                ; 9B9E  12
        RES 7,A                  ; 9B9F  CB BF
        DB $ED,$BF               ; 9BA1  ED BF  invalid ED opcode
        DEC B                    ; 9BA3  05
        INC (HL)                 ; 9BA4  34
        LD (DE),A                ; 9BA5  12
        DB $DD,$BF               ; 9BA6  DD BF  CP A (non-standard encoding)
        DEC B                    ; 9BA8  05
        INC (HL)                 ; 9BA9  34
        LD (DE),A                ; 9BAA  12
        RES 7,(IX+$05),A         ; 9BAB  DD CB 05 BF
        RES 7,(IX-$05),A         ; 9BAF  DD CB FB BF
        DB $FD,$BF               ; 9BB3  FD BF  CP A (non-standard encoding)
        DEC B                    ; 9BB5  05
        INC (HL)                 ; 9BB6  34
        LD (DE),A                ; 9BB7  12
        RES 7,(IY+$05),A         ; 9BB8  FD CB 05 BF
        RES 7,(IY-$05),A         ; 9BBC  FD CB FB BF
        RET NZ                   ; 9BC0  C0
        DEC B                    ; 9BC1  05
        INC (HL)                 ; 9BC2  34
        LD (DE),A                ; 9BC3  12
        SET 0,B                  ; 9BC4  CB C0
        DB $ED,$C0               ; 9BC6  ED C0  invalid ED opcode
        DEC B                    ; 9BC8  05
        INC (HL)                 ; 9BC9  34
        LD (DE),A                ; 9BCA  12
        DB $DD,$C0               ; 9BCB  DD C0  RET NZ (non-standard encoding)
        DEC B                    ; 9BCD  05
        INC (HL)                 ; 9BCE  34
        LD (DE),A                ; 9BCF  12
        SET 0,(IX+$05),B         ; 9BD0  DD CB 05 C0
        SET 0,(IX-$05),B         ; 9BD4  DD CB FB C0
        DB $FD,$C0               ; 9BD8  FD C0  RET NZ (non-standard encoding)
        DEC B                    ; 9BDA  05
        INC (HL)                 ; 9BDB  34
        LD (DE),A                ; 9BDC  12
        SET 0,(IY+$05),B         ; 9BDD  FD CB 05 C0
        SET 0,(IY-$05),B         ; 9BE1  FD CB FB C0
        POP BC                   ; 9BE5  C1
        DEC B                    ; 9BE6  05
        INC (HL)                 ; 9BE7  34
        LD (DE),A                ; 9BE8  12
        SET 0,C                  ; 9BE9  CB C1
        DB $ED,$C1               ; 9BEB  ED C1  invalid ED opcode
        DEC B                    ; 9BED  05
        INC (HL)                 ; 9BEE  34
        LD (DE),A                ; 9BEF  12
        DB $DD,$C1               ; 9BF0  DD C1  POP BC (non-standard encoding)
        DEC B                    ; 9BF2  05
        INC (HL)                 ; 9BF3  34
        LD (DE),A                ; 9BF4  12
        SET 0,(IX+$05),C         ; 9BF5  DD CB 05 C1
        SET 0,(IX-$05),C         ; 9BF9  DD CB FB C1
        DB $FD,$C1               ; 9BFD  FD C1  POP BC (non-standard encoding)
        DEC B                    ; 9BFF  05
        INC (HL)                 ; 9C00  34
        LD (DE),A                ; 9C01  12
        SET 0,(IY+$05),C         ; 9C02  FD CB 05 C1
        SET 0,(IY-$05),C         ; 9C06  FD CB FB C1
        JP NZ,$3405              ; 9C0A  C2 05 34
        LD (DE),A                ; 9C0D  12
        SET 0,D                  ; 9C0E  CB C2
        DB $ED,$C2               ; 9C10  ED C2  invalid ED opcode
        DEC B                    ; 9C12  05
        INC (HL)                 ; 9C13  34
        LD (DE),A                ; 9C14  12
        DB $DD,$C2,$05,$34       ; 9C15  DD C2 05 34  JP NZ,$3405 (non-standard encoding)
        LD (DE),A                ; 9C19  12
        SET 0,(IX+$05),D         ; 9C1A  DD CB 05 C2
        SET 0,(IX-$05),D         ; 9C1E  DD CB FB C2
        DB $FD,$C2,$05,$34       ; 9C22  FD C2 05 34  JP NZ,$3405 (non-standard encoding)
        LD (DE),A                ; 9C26  12
        SET 0,(IY+$05),D         ; 9C27  FD CB 05 C2
        SET 0,(IY-$05),D         ; 9C2B  FD CB FB C2
        JP $3405                 ; 9C2F  C3 05 34
        LD (DE),A                ; 9C32  12
        SET 0,E                  ; 9C33  CB C3
        DB $ED,$C3               ; 9C35  ED C3  invalid ED opcode
        DEC B                    ; 9C37  05
        INC (HL)                 ; 9C38  34
        LD (DE),A                ; 9C39  12
        DB $DD,$C3,$05,$34       ; 9C3A  DD C3 05 34  JP $3405 (non-standard encoding)
        LD (DE),A                ; 9C3E  12
        SET 0,(IX+$05),E         ; 9C3F  DD CB 05 C3
        SET 0,(IX-$05),E         ; 9C43  DD CB FB C3
        DB $FD,$C3,$05,$34       ; 9C47  FD C3 05 34  JP $3405 (non-standard encoding)
        LD (DE),A                ; 9C4B  12
        SET 0,(IY+$05),E         ; 9C4C  FD CB 05 C3
        SET 0,(IY-$05),E         ; 9C50  FD CB FB C3
        CALL NZ,$3405            ; 9C54  C4 05 34
        LD (DE),A                ; 9C57  12
        SET 0,H                  ; 9C58  CB C4
        DB $ED,$C4               ; 9C5A  ED C4  invalid ED opcode
        DEC B                    ; 9C5C  05
        INC (HL)                 ; 9C5D  34
        LD (DE),A                ; 9C5E  12
        DB $DD,$C4,$05,$34       ; 9C5F  DD C4 05 34  CALL NZ,$3405 (non-standard encoding)
        LD (DE),A                ; 9C63  12
        SET 0,(IX+$05),H         ; 9C64  DD CB 05 C4
        SET 0,(IX-$05),H         ; 9C68  DD CB FB C4
        DB $FD,$C4,$05,$34       ; 9C6C  FD C4 05 34  CALL NZ,$3405 (non-standard encoding)
        LD (DE),A                ; 9C70  12
        SET 0,(IY+$05),H         ; 9C71  FD CB 05 C4
        SET 0,(IY-$05),H         ; 9C75  FD CB FB C4
        PUSH BC                  ; 9C79  C5
        DEC B                    ; 9C7A  05
        INC (HL)                 ; 9C7B  34
        LD (DE),A                ; 9C7C  12
        SET 0,L                  ; 9C7D  CB C5
        DB $ED,$C5               ; 9C7F  ED C5  invalid ED opcode
        DEC B                    ; 9C81  05
        INC (HL)                 ; 9C82  34
        LD (DE),A                ; 9C83  12
        DB $DD,$C5               ; 9C84  DD C5  PUSH BC (non-standard encoding)
        DEC B                    ; 9C86  05
        INC (HL)                 ; 9C87  34
        LD (DE),A                ; 9C88  12
        SET 0,(IX+$05),L         ; 9C89  DD CB 05 C5
        SET 0,(IX-$05),L         ; 9C8D  DD CB FB C5
        DB $FD,$C5               ; 9C91  FD C5  PUSH BC (non-standard encoding)
        DEC B                    ; 9C93  05
        INC (HL)                 ; 9C94  34
        LD (DE),A                ; 9C95  12
        SET 0,(IY+$05),L         ; 9C96  FD CB 05 C5
        SET 0,(IY-$05),L         ; 9C9A  FD CB FB C5
        ADD A,$05                ; 9C9E  C6 05
        INC (HL)                 ; 9CA0  34
        LD (DE),A                ; 9CA1  12
        SET 0,(HL)               ; 9CA2  CB C6
        DB $ED,$C6               ; 9CA4  ED C6  invalid ED opcode
        DEC B                    ; 9CA6  05
        INC (HL)                 ; 9CA7  34
        LD (DE),A                ; 9CA8  12
        DB $DD,$C6,$05           ; 9CA9  DD C6 05  ADD A,$05 (non-standard encoding)
        INC (HL)                 ; 9CAC  34
        LD (DE),A                ; 9CAD  12
        SET 0,(IX+$05)           ; 9CAE  DD CB 05 C6
        SET 0,(IX-$05)           ; 9CB2  DD CB FB C6
        DB $FD,$C6,$05           ; 9CB6  FD C6 05  ADD A,$05 (non-standard encoding)
        INC (HL)                 ; 9CB9  34
        LD (DE),A                ; 9CBA  12
        SET 0,(IY+$05)           ; 9CBB  FD CB 05 C6
        SET 0,(IY-$05)           ; 9CBF  FD CB FB C6
        RST $00                  ; 9CC3  C7
        DEC B                    ; 9CC4  05
        INC (HL)                 ; 9CC5  34
        LD (DE),A                ; 9CC6  12
        SET 0,A                  ; 9CC7  CB C7
        DB $ED,$C7               ; 9CC9  ED C7  invalid ED opcode
        DEC B                    ; 9CCB  05
        INC (HL)                 ; 9CCC  34
        LD (DE),A                ; 9CCD  12
        DB $DD,$C7               ; 9CCE  DD C7  RST $00 (non-standard encoding)
        DEC B                    ; 9CD0  05
        INC (HL)                 ; 9CD1  34
        LD (DE),A                ; 9CD2  12
        SET 0,(IX+$05),A         ; 9CD3  DD CB 05 C7
        SET 0,(IX-$05),A         ; 9CD7  DD CB FB C7
        DB $FD,$C7               ; 9CDB  FD C7  RST $00 (non-standard encoding)
        DEC B                    ; 9CDD  05
        INC (HL)                 ; 9CDE  34
        LD (DE),A                ; 9CDF  12
        SET 0,(IY+$05),A         ; 9CE0  FD CB 05 C7
        SET 0,(IY-$05),A         ; 9CE4  FD CB FB C7
        RET Z                    ; 9CE8  C8
        DEC B                    ; 9CE9  05
        INC (HL)                 ; 9CEA  34
        LD (DE),A                ; 9CEB  12
        SET 1,B                  ; 9CEC  CB C8
        DB $ED,$C8               ; 9CEE  ED C8  invalid ED opcode
        DEC B                    ; 9CF0  05
        INC (HL)                 ; 9CF1  34
        LD (DE),A                ; 9CF2  12
        DB $DD,$C8               ; 9CF3  DD C8  RET Z (non-standard encoding)
        DEC B                    ; 9CF5  05
        INC (HL)                 ; 9CF6  34
        LD (DE),A                ; 9CF7  12
        SET 1,(IX+$05),B         ; 9CF8  DD CB 05 C8
        SET 1,(IX-$05),B         ; 9CFC  DD CB FB C8
        DB $FD,$C8               ; 9D00  FD C8  RET Z (non-standard encoding)
        DEC B                    ; 9D02  05
        INC (HL)                 ; 9D03  34
        LD (DE),A                ; 9D04  12
        SET 1,(IY+$05),B         ; 9D05  FD CB 05 C8
        SET 1,(IY-$05),B         ; 9D09  FD CB FB C8
        RET                      ; 9D0D  C9
        DEC B                    ; 9D0E  05
        INC (HL)                 ; 9D0F  34
        LD (DE),A                ; 9D10  12
        SET 1,C                  ; 9D11  CB C9
        DB $ED,$C9               ; 9D13  ED C9  invalid ED opcode
        DEC B                    ; 9D15  05
        INC (HL)                 ; 9D16  34
        LD (DE),A                ; 9D17  12
        DB $DD,$C9               ; 9D18  DD C9  RET (non-standard encoding)
        DEC B                    ; 9D1A  05
        INC (HL)                 ; 9D1B  34
        LD (DE),A                ; 9D1C  12
        SET 1,(IX+$05),C         ; 9D1D  DD CB 05 C9
        SET 1,(IX-$05),C         ; 9D21  DD CB FB C9
        DB $FD,$C9               ; 9D25  FD C9  RET (non-standard encoding)
        DEC B                    ; 9D27  05
        INC (HL)                 ; 9D28  34
        LD (DE),A                ; 9D29  12
        SET 1,(IY+$05),C         ; 9D2A  FD CB 05 C9
        SET 1,(IY-$05),C         ; 9D2E  FD CB FB C9
        JP Z,$3405               ; 9D32  CA 05 34
        LD (DE),A                ; 9D35  12
        SET 1,D                  ; 9D36  CB CA
        DB $ED,$CA               ; 9D38  ED CA  invalid ED opcode
        DEC B                    ; 9D3A  05
        INC (HL)                 ; 9D3B  34
        LD (DE),A                ; 9D3C  12
        DB $DD,$CA,$05,$34       ; 9D3D  DD CA 05 34  JP Z,$3405 (non-standard encoding)
        LD (DE),A                ; 9D41  12
        SET 1,(IX+$05),D         ; 9D42  DD CB 05 CA
        SET 1,(IX-$05),D         ; 9D46  DD CB FB CA
        DB $FD,$CA,$05,$34       ; 9D4A  FD CA 05 34  JP Z,$3405 (non-standard encoding)
        LD (DE),A                ; 9D4E  12
        SET 1,(IY+$05),D         ; 9D4F  FD CB 05 CA
        SET 1,(IY-$05),D         ; 9D53  FD CB FB CA
        SET 1,E                  ; 9D57  CB CB
        DB $ED,$CB               ; 9D59  ED CB  invalid ED opcode
        DEC B                    ; 9D5B  05
        INC (HL)                 ; 9D5C  34
        LD (DE),A                ; 9D5D  12
        SET 1,(IX+$05),E         ; 9D5E  DD CB 05 CB
        SET 1,(IX-$05),E         ; 9D62  DD CB FB CB
        SET 1,(IY+$05),E         ; 9D66  FD CB 05 CB
        SET 1,(IY-$05),E         ; 9D6A  FD CB FB CB
        CALL Z,$3405             ; 9D6E  CC 05 34
        LD (DE),A                ; 9D71  12
        SET 1,H                  ; 9D72  CB CC
        DB $ED,$CC               ; 9D74  ED CC  invalid ED opcode
        DEC B                    ; 9D76  05
        INC (HL)                 ; 9D77  34
        LD (DE),A                ; 9D78  12
        DB $DD,$CC,$05,$34       ; 9D79  DD CC 05 34  CALL Z,$3405 (non-standard encoding)
        LD (DE),A                ; 9D7D  12
        SET 1,(IX+$05),H         ; 9D7E  DD CB 05 CC
        SET 1,(IX-$05),H         ; 9D82  DD CB FB CC
        DB $FD,$CC,$05,$34       ; 9D86  FD CC 05 34  CALL Z,$3405 (non-standard encoding)
        LD (DE),A                ; 9D8A  12
        SET 1,(IY+$05),H         ; 9D8B  FD CB 05 CC
        SET 1,(IY-$05),H         ; 9D8F  FD CB FB CC
        CALL $3405               ; 9D93  CD 05 34
        LD (DE),A                ; 9D96  12
        SET 1,L                  ; 9D97  CB CD
        DB $ED,$CD               ; 9D99  ED CD  invalid ED opcode
        DEC B                    ; 9D9B  05
        INC (HL)                 ; 9D9C  34
        LD (DE),A                ; 9D9D  12
        DB $DD,$CD,$05,$34       ; 9D9E  DD CD 05 34  CALL $3405 (non-standard encoding)
        LD (DE),A                ; 9DA2  12
        SET 1,(IX+$05),L         ; 9DA3  DD CB 05 CD
        SET 1,(IX-$05),L         ; 9DA7  DD CB FB CD
        DB $FD,$CD,$05,$34       ; 9DAB  FD CD 05 34  CALL $3405 (non-standard encoding)
        LD (DE),A                ; 9DAF  12
        SET 1,(IY+$05),L         ; 9DB0  FD CB 05 CD
        SET 1,(IY-$05),L         ; 9DB4  FD CB FB CD
        ADC A,$05                ; 9DB8  CE 05
        INC (HL)                 ; 9DBA  34
        LD (DE),A                ; 9DBB  12
        SET 1,(HL)               ; 9DBC  CB CE
        DB $ED,$CE               ; 9DBE  ED CE  invalid ED opcode
        DEC B                    ; 9DC0  05
        INC (HL)                 ; 9DC1  34
        LD (DE),A                ; 9DC2  12
        DB $DD,$CE,$05           ; 9DC3  DD CE 05  ADC A,$05 (non-standard encoding)
        INC (HL)                 ; 9DC6  34
        LD (DE),A                ; 9DC7  12
        SET 1,(IX+$05)           ; 9DC8  DD CB 05 CE
        SET 1,(IX-$05)           ; 9DCC  DD CB FB CE
        DB $FD,$CE,$05           ; 9DD0  FD CE 05  ADC A,$05 (non-standard encoding)
        INC (HL)                 ; 9DD3  34
        LD (DE),A                ; 9DD4  12
        SET 1,(IY+$05)           ; 9DD5  FD CB 05 CE
        SET 1,(IY-$05)           ; 9DD9  FD CB FB CE
        RST $08                  ; 9DDD  CF
        DEC B                    ; 9DDE  05
        INC (HL)                 ; 9DDF  34
        LD (DE),A                ; 9DE0  12
        SET 1,A                  ; 9DE1  CB CF
        DB $ED,$CF               ; 9DE3  ED CF  invalid ED opcode
        DEC B                    ; 9DE5  05
        INC (HL)                 ; 9DE6  34
        LD (DE),A                ; 9DE7  12
        DB $DD,$CF               ; 9DE8  DD CF  RST $08 (non-standard encoding)
        DEC B                    ; 9DEA  05
        INC (HL)                 ; 9DEB  34
        LD (DE),A                ; 9DEC  12
        SET 1,(IX+$05),A         ; 9DED  DD CB 05 CF
        SET 1,(IX-$05),A         ; 9DF1  DD CB FB CF
        DB $FD,$CF               ; 9DF5  FD CF  RST $08 (non-standard encoding)
        DEC B                    ; 9DF7  05
        INC (HL)                 ; 9DF8  34
        LD (DE),A                ; 9DF9  12
        SET 1,(IY+$05),A         ; 9DFA  FD CB 05 CF
        SET 1,(IY-$05),A         ; 9DFE  FD CB FB CF
        RET NC                   ; 9E02  D0
        DEC B                    ; 9E03  05
        INC (HL)                 ; 9E04  34
        LD (DE),A                ; 9E05  12
        SET 2,B                  ; 9E06  CB D0
        DB $ED,$D0               ; 9E08  ED D0  invalid ED opcode
        DEC B                    ; 9E0A  05
        INC (HL)                 ; 9E0B  34
        LD (DE),A                ; 9E0C  12
        DB $DD,$D0               ; 9E0D  DD D0  RET NC (non-standard encoding)
        DEC B                    ; 9E0F  05
        INC (HL)                 ; 9E10  34
        LD (DE),A                ; 9E11  12
        SET 2,(IX+$05),B         ; 9E12  DD CB 05 D0
        SET 2,(IX-$05),B         ; 9E16  DD CB FB D0
        DB $FD,$D0               ; 9E1A  FD D0  RET NC (non-standard encoding)
        DEC B                    ; 9E1C  05
        INC (HL)                 ; 9E1D  34
        LD (DE),A                ; 9E1E  12
        SET 2,(IY+$05),B         ; 9E1F  FD CB 05 D0
        SET 2,(IY-$05),B         ; 9E23  FD CB FB D0
        POP DE                   ; 9E27  D1
        DEC B                    ; 9E28  05
        INC (HL)                 ; 9E29  34
        LD (DE),A                ; 9E2A  12
        SET 2,C                  ; 9E2B  CB D1
        DB $ED,$D1               ; 9E2D  ED D1  invalid ED opcode
        DEC B                    ; 9E2F  05
        INC (HL)                 ; 9E30  34
        LD (DE),A                ; 9E31  12
        DB $DD,$D1               ; 9E32  DD D1  POP DE (non-standard encoding)
        DEC B                    ; 9E34  05
        INC (HL)                 ; 9E35  34
        LD (DE),A                ; 9E36  12
        SET 2,(IX+$05),C         ; 9E37  DD CB 05 D1
        SET 2,(IX-$05),C         ; 9E3B  DD CB FB D1
        DB $FD,$D1               ; 9E3F  FD D1  POP DE (non-standard encoding)
        DEC B                    ; 9E41  05
        INC (HL)                 ; 9E42  34
        LD (DE),A                ; 9E43  12
        SET 2,(IY+$05),C         ; 9E44  FD CB 05 D1
        SET 2,(IY-$05),C         ; 9E48  FD CB FB D1
        JP NC,$3405              ; 9E4C  D2 05 34
        LD (DE),A                ; 9E4F  12
        SET 2,D                  ; 9E50  CB D2
        DB $ED,$D2               ; 9E52  ED D2  invalid ED opcode
        DEC B                    ; 9E54  05
        INC (HL)                 ; 9E55  34
        LD (DE),A                ; 9E56  12
        DB $DD,$D2,$05,$34       ; 9E57  DD D2 05 34  JP NC,$3405 (non-standard encoding)
        LD (DE),A                ; 9E5B  12
        SET 2,(IX+$05),D         ; 9E5C  DD CB 05 D2
        SET 2,(IX-$05),D         ; 9E60  DD CB FB D2
        DB $FD,$D2,$05,$34       ; 9E64  FD D2 05 34  JP NC,$3405 (non-standard encoding)
        LD (DE),A                ; 9E68  12
        SET 2,(IY+$05),D         ; 9E69  FD CB 05 D2
        SET 2,(IY-$05),D         ; 9E6D  FD CB FB D2
        OUT ($05),A              ; 9E71  D3 05
        INC (HL)                 ; 9E73  34
        LD (DE),A                ; 9E74  12
        SET 2,E                  ; 9E75  CB D3
        DB $ED,$D3               ; 9E77  ED D3  invalid ED opcode
        DEC B                    ; 9E79  05
        INC (HL)                 ; 9E7A  34
        LD (DE),A                ; 9E7B  12
        DB $DD,$D3,$05           ; 9E7C  DD D3 05  OUT ($05),A (non-standard encoding)
        INC (HL)                 ; 9E7F  34
        LD (DE),A                ; 9E80  12
        SET 2,(IX+$05),E         ; 9E81  DD CB 05 D3
        SET 2,(IX-$05),E         ; 9E85  DD CB FB D3
        DB $FD,$D3,$05           ; 9E89  FD D3 05  OUT ($05),A (non-standard encoding)
        INC (HL)                 ; 9E8C  34
        LD (DE),A                ; 9E8D  12
        SET 2,(IY+$05),E         ; 9E8E  FD CB 05 D3
        SET 2,(IY-$05),E         ; 9E92  FD CB FB D3
        CALL NC,$3405            ; 9E96  D4 05 34
        LD (DE),A                ; 9E99  12
        SET 2,H                  ; 9E9A  CB D4
        DB $ED,$D4               ; 9E9C  ED D4  invalid ED opcode
        DEC B                    ; 9E9E  05
        INC (HL)                 ; 9E9F  34
        LD (DE),A                ; 9EA0  12
        DB $DD,$D4,$05,$34       ; 9EA1  DD D4 05 34  CALL NC,$3405 (non-standard encoding)
        LD (DE),A                ; 9EA5  12
        SET 2,(IX+$05),H         ; 9EA6  DD CB 05 D4
        SET 2,(IX-$05),H         ; 9EAA  DD CB FB D4
        DB $FD,$D4,$05,$34       ; 9EAE  FD D4 05 34  CALL NC,$3405 (non-standard encoding)
        LD (DE),A                ; 9EB2  12
        SET 2,(IY+$05),H         ; 9EB3  FD CB 05 D4
        SET 2,(IY-$05),H         ; 9EB7  FD CB FB D4
        PUSH DE                  ; 9EBB  D5
        DEC B                    ; 9EBC  05
        INC (HL)                 ; 9EBD  34
        LD (DE),A                ; 9EBE  12
        SET 2,L                  ; 9EBF  CB D5
        DB $ED,$D5               ; 9EC1  ED D5  invalid ED opcode
        DEC B                    ; 9EC3  05
        INC (HL)                 ; 9EC4  34
        LD (DE),A                ; 9EC5  12
        DB $DD,$D5               ; 9EC6  DD D5  PUSH DE (non-standard encoding)
        DEC B                    ; 9EC8  05
        INC (HL)                 ; 9EC9  34
        LD (DE),A                ; 9ECA  12
        SET 2,(IX+$05),L         ; 9ECB  DD CB 05 D5
        SET 2,(IX-$05),L         ; 9ECF  DD CB FB D5
        DB $FD,$D5               ; 9ED3  FD D5  PUSH DE (non-standard encoding)
        DEC B                    ; 9ED5  05
        INC (HL)                 ; 9ED6  34
        LD (DE),A                ; 9ED7  12
        SET 2,(IY+$05),L         ; 9ED8  FD CB 05 D5
        SET 2,(IY-$05),L         ; 9EDC  FD CB FB D5
        SUB $05                  ; 9EE0  D6 05
        INC (HL)                 ; 9EE2  34
        LD (DE),A                ; 9EE3  12
        SET 2,(HL)               ; 9EE4  CB D6
        DB $ED,$D6               ; 9EE6  ED D6  invalid ED opcode
        DEC B                    ; 9EE8  05
        INC (HL)                 ; 9EE9  34
        LD (DE),A                ; 9EEA  12
        DB $DD,$D6,$05           ; 9EEB  DD D6 05  SUB $05 (non-standard encoding)
        INC (HL)                 ; 9EEE  34
        LD (DE),A                ; 9EEF  12
        SET 2,(IX+$05)           ; 9EF0  DD CB 05 D6
        SET 2,(IX-$05)           ; 9EF4  DD CB FB D6
        DB $FD,$D6,$05           ; 9EF8  FD D6 05  SUB $05 (non-standard encoding)
        INC (HL)                 ; 9EFB  34
        LD (DE),A                ; 9EFC  12
        SET 2,(IY+$05)           ; 9EFD  FD CB 05 D6
        SET 2,(IY-$05)           ; 9F01  FD CB FB D6
        RST $10                  ; 9F05  D7
        DEC B                    ; 9F06  05
        INC (HL)                 ; 9F07  34
        LD (DE),A                ; 9F08  12
        SET 2,A                  ; 9F09  CB D7
        DB $ED,$D7               ; 9F0B  ED D7  invalid ED opcode
        DEC B                    ; 9F0D  05
        INC (HL)                 ; 9F0E  34
        LD (DE),A                ; 9F0F  12
        DB $DD,$D7               ; 9F10  DD D7  RST $10 (non-standard encoding)
        DEC B                    ; 9F12  05
        INC (HL)                 ; 9F13  34
        LD (DE),A                ; 9F14  12
        SET 2,(IX+$05),A         ; 9F15  DD CB 05 D7
        SET 2,(IX-$05),A         ; 9F19  DD CB FB D7
        DB $FD,$D7               ; 9F1D  FD D7  RST $10 (non-standard encoding)
        DEC B                    ; 9F1F  05
        INC (HL)                 ; 9F20  34
        LD (DE),A                ; 9F21  12
        SET 2,(IY+$05),A         ; 9F22  FD CB 05 D7
        SET 2,(IY-$05),A         ; 9F26  FD CB FB D7
        RET C                    ; 9F2A  D8
        DEC B                    ; 9F2B  05
        INC (HL)                 ; 9F2C  34
        LD (DE),A                ; 9F2D  12
        SET 3,B                  ; 9F2E  CB D8
        DB $ED,$D8               ; 9F30  ED D8  invalid ED opcode
        DEC B                    ; 9F32  05
        INC (HL)                 ; 9F33  34
        LD (DE),A                ; 9F34  12
        DB $DD,$D8               ; 9F35  DD D8  RET C (non-standard encoding)
        DEC B                    ; 9F37  05
        INC (HL)                 ; 9F38  34
        LD (DE),A                ; 9F39  12
        SET 3,(IX+$05),B         ; 9F3A  DD CB 05 D8
        SET 3,(IX-$05),B         ; 9F3E  DD CB FB D8
        DB $FD,$D8               ; 9F42  FD D8  RET C (non-standard encoding)
        DEC B                    ; 9F44  05
        INC (HL)                 ; 9F45  34
        LD (DE),A                ; 9F46  12
        SET 3,(IY+$05),B         ; 9F47  FD CB 05 D8
        SET 3,(IY-$05),B         ; 9F4B  FD CB FB D8
        EXX                      ; 9F4F  D9
        DEC B                    ; 9F50  05
        INC (HL)                 ; 9F51  34
        LD (DE),A                ; 9F52  12
        SET 3,C                  ; 9F53  CB D9
        DB $ED,$D9               ; 9F55  ED D9  invalid ED opcode
        DEC B                    ; 9F57  05
        INC (HL)                 ; 9F58  34
        LD (DE),A                ; 9F59  12
        DB $DD,$D9               ; 9F5A  DD D9  EXX (non-standard encoding)
        DEC B                    ; 9F5C  05
        INC (HL)                 ; 9F5D  34
        LD (DE),A                ; 9F5E  12
        SET 3,(IX+$05),C         ; 9F5F  DD CB 05 D9
        SET 3,(IX-$05),C         ; 9F63  DD CB FB D9
        DB $FD,$D9               ; 9F67  FD D9  EXX (non-standard encoding)
        DEC B                    ; 9F69  05
        INC (HL)                 ; 9F6A  34
        LD (DE),A                ; 9F6B  12
        SET 3,(IY+$05),C         ; 9F6C  FD CB 05 D9
        SET 3,(IY-$05),C         ; 9F70  FD CB FB D9
        JP C,$3405               ; 9F74  DA 05 34
        LD (DE),A                ; 9F77  12
        SET 3,D                  ; 9F78  CB DA
        DB $ED,$DA               ; 9F7A  ED DA  invalid ED opcode
        DEC B                    ; 9F7C  05
        INC (HL)                 ; 9F7D  34
        LD (DE),A                ; 9F7E  12
        DB $DD,$DA,$05,$34       ; 9F7F  DD DA 05 34  JP C,$3405 (non-standard encoding)
        LD (DE),A                ; 9F83  12
        SET 3,(IX+$05),D         ; 9F84  DD CB 05 DA
        SET 3,(IX-$05),D         ; 9F88  DD CB FB DA
        DB $FD,$DA,$05,$34       ; 9F8C  FD DA 05 34  JP C,$3405 (non-standard encoding)
        LD (DE),A                ; 9F90  12
        SET 3,(IY+$05),D         ; 9F91  FD CB 05 DA
        SET 3,(IY-$05),D         ; 9F95  FD CB FB DA
        IN A,($05)               ; 9F99  DB 05
        INC (HL)                 ; 9F9B  34
        LD (DE),A                ; 9F9C  12
        SET 3,E                  ; 9F9D  CB DB
        DB $ED,$DB               ; 9F9F  ED DB  invalid ED opcode
        DEC B                    ; 9FA1  05
        INC (HL)                 ; 9FA2  34
        LD (DE),A                ; 9FA3  12
        DB $DD,$DB,$05           ; 9FA4  DD DB 05  IN A,($05) (non-standard encoding)
        INC (HL)                 ; 9FA7  34
        LD (DE),A                ; 9FA8  12
        SET 3,(IX+$05),E         ; 9FA9  DD CB 05 DB
        SET 3,(IX-$05),E         ; 9FAD  DD CB FB DB
        DB $FD,$DB,$05           ; 9FB1  FD DB 05  IN A,($05) (non-standard encoding)
        INC (HL)                 ; 9FB4  34
        LD (DE),A                ; 9FB5  12
        SET 3,(IY+$05),E         ; 9FB6  FD CB 05 DB
        SET 3,(IY-$05),E         ; 9FBA  FD CB FB DB
        CALL C,$3405             ; 9FBE  DC 05 34
        LD (DE),A                ; 9FC1  12
        SET 3,H                  ; 9FC2  CB DC
        DB $ED,$DC               ; 9FC4  ED DC  invalid ED opcode
        DEC B                    ; 9FC6  05
        INC (HL)                 ; 9FC7  34
        LD (DE),A                ; 9FC8  12
        DB $DD,$DC,$05,$34       ; 9FC9  DD DC 05 34  CALL C,$3405 (non-standard encoding)
        LD (DE),A                ; 9FCD  12
        SET 3,(IX+$05),H         ; 9FCE  DD CB 05 DC
        SET 3,(IX-$05),H         ; 9FD2  DD CB FB DC
        DB $FD,$DC,$05,$34       ; 9FD6  FD DC 05 34  CALL C,$3405 (non-standard encoding)
        LD (DE),A                ; 9FDA  12
        SET 3,(IY+$05),H         ; 9FDB  FD CB 05 DC
        SET 3,(IY-$05),H         ; 9FDF  FD CB FB DC
        SET 3,L                  ; 9FE3  CB DD
        DB $ED,$DD               ; 9FE5  ED DD  invalid ED opcode
        DEC B                    ; 9FE7  05
        INC (HL)                 ; 9FE8  34
        LD (DE),A                ; 9FE9  12
        SET 3,(IX+$05),L         ; 9FEA  DD CB 05 DD
        SET 3,(IX-$05),L         ; 9FEE  DD CB FB DD
        SET 3,(IY+$05),L         ; 9FF2  FD CB 05 DD
        SET 3,(IY-$05),L         ; 9FF6  FD CB FB DD
        SBC A,$05                ; 9FFA  DE 05
        INC (HL)                 ; 9FFC  34
        LD (DE),A                ; 9FFD  12
        SET 3,(HL)               ; 9FFE  CB DE
        DB $ED,$DE               ; A000  ED DE  invalid ED opcode
        DEC B                    ; A002  05
        INC (HL)                 ; A003  34
        LD (DE),A                ; A004  12
        DB $DD,$DE,$05           ; A005  DD DE 05  SBC A,$05 (non-standard encoding)
        INC (HL)                 ; A008  34
        LD (DE),A                ; A009  12
        SET 3,(IX+$05)           ; A00A  DD CB 05 DE
        SET 3,(IX-$05)           ; A00E  DD CB FB DE
        DB $FD,$DE,$05           ; A012  FD DE 05  SBC A,$05 (non-standard encoding)
        INC (HL)                 ; A015  34
        LD (DE),A                ; A016  12
        SET 3,(IY+$05)           ; A017  FD CB 05 DE
        SET 3,(IY-$05)           ; A01B  FD CB FB DE
        RST $18                  ; A01F  DF
        DEC B                    ; A020  05
        INC (HL)                 ; A021  34
        LD (DE),A                ; A022  12
        SET 3,A                  ; A023  CB DF
        DB $ED,$DF               ; A025  ED DF  invalid ED opcode
        DEC B                    ; A027  05
        INC (HL)                 ; A028  34
        LD (DE),A                ; A029  12
        DB $DD,$DF               ; A02A  DD DF  RST $18 (non-standard encoding)
        DEC B                    ; A02C  05
        INC (HL)                 ; A02D  34
        LD (DE),A                ; A02E  12
        SET 3,(IX+$05),A         ; A02F  DD CB 05 DF
        SET 3,(IX-$05),A         ; A033  DD CB FB DF
        DB $FD,$DF               ; A037  FD DF  RST $18 (non-standard encoding)
        DEC B                    ; A039  05
        INC (HL)                 ; A03A  34
        LD (DE),A                ; A03B  12
        SET 3,(IY+$05),A         ; A03C  FD CB 05 DF
        SET 3,(IY-$05),A         ; A040  FD CB FB DF
        RET PO                   ; A044  E0
        DEC B                    ; A045  05
        INC (HL)                 ; A046  34
        LD (DE),A                ; A047  12
        SET 4,B                  ; A048  CB E0
        DB $ED,$E0               ; A04A  ED E0  invalid ED opcode
        DEC B                    ; A04C  05
        INC (HL)                 ; A04D  34
        LD (DE),A                ; A04E  12
        DB $DD,$E0               ; A04F  DD E0  RET PO (non-standard encoding)
        DEC B                    ; A051  05
        INC (HL)                 ; A052  34
        LD (DE),A                ; A053  12
        SET 4,(IX+$05),B         ; A054  DD CB 05 E0
        SET 4,(IX-$05),B         ; A058  DD CB FB E0
        DB $FD,$E0               ; A05C  FD E0  RET PO (non-standard encoding)
        DEC B                    ; A05E  05
        INC (HL)                 ; A05F  34
        LD (DE),A                ; A060  12
        SET 4,(IY+$05),B         ; A061  FD CB 05 E0
        SET 4,(IY-$05),B         ; A065  FD CB FB E0
        POP HL                   ; A069  E1
        DEC B                    ; A06A  05
        INC (HL)                 ; A06B  34
        LD (DE),A                ; A06C  12
        SET 4,C                  ; A06D  CB E1
        DB $ED,$E1               ; A06F  ED E1  invalid ED opcode
        DEC B                    ; A071  05
        INC (HL)                 ; A072  34
        LD (DE),A                ; A073  12
        POP IX                   ; A074  DD E1
        DEC B                    ; A076  05
        INC (HL)                 ; A077  34
        LD (DE),A                ; A078  12
        SET 4,(IX+$05),C         ; A079  DD CB 05 E1
        SET 4,(IX-$05),C         ; A07D  DD CB FB E1
        POP IY                   ; A081  FD E1
        DEC B                    ; A083  05
        INC (HL)                 ; A084  34
        LD (DE),A                ; A085  12
        SET 4,(IY+$05),C         ; A086  FD CB 05 E1
        SET 4,(IY-$05),C         ; A08A  FD CB FB E1
        JP PO,$3405              ; A08E  E2 05 34
        LD (DE),A                ; A091  12
        SET 4,D                  ; A092  CB E2
        DB $ED,$E2               ; A094  ED E2  invalid ED opcode
        DEC B                    ; A096  05
        INC (HL)                 ; A097  34
        LD (DE),A                ; A098  12
        DB $DD,$E2,$05,$34       ; A099  DD E2 05 34  JP PO,$3405 (non-standard encoding)
        LD (DE),A                ; A09D  12
        SET 4,(IX+$05),D         ; A09E  DD CB 05 E2
        SET 4,(IX-$05),D         ; A0A2  DD CB FB E2
        DB $FD,$E2,$05,$34       ; A0A6  FD E2 05 34  JP PO,$3405 (non-standard encoding)
        LD (DE),A                ; A0AA  12
        SET 4,(IY+$05),D         ; A0AB  FD CB 05 E2
        SET 4,(IY-$05),D         ; A0AF  FD CB FB E2
        EX (SP),HL               ; A0B3  E3
        DEC B                    ; A0B4  05
        INC (HL)                 ; A0B5  34
        LD (DE),A                ; A0B6  12
        SET 4,E                  ; A0B7  CB E3
        DB $ED,$E3               ; A0B9  ED E3  invalid ED opcode
        DEC B                    ; A0BB  05
        INC (HL)                 ; A0BC  34
        LD (DE),A                ; A0BD  12
        EX (SP),IX               ; A0BE  DD E3
        DEC B                    ; A0C0  05
        INC (HL)                 ; A0C1  34
        LD (DE),A                ; A0C2  12
        SET 4,(IX+$05),E         ; A0C3  DD CB 05 E3
        SET 4,(IX-$05),E         ; A0C7  DD CB FB E3
        EX (SP),IY               ; A0CB  FD E3
        DEC B                    ; A0CD  05
        INC (HL)                 ; A0CE  34
        LD (DE),A                ; A0CF  12
        SET 4,(IY+$05),E         ; A0D0  FD CB 05 E3
        SET 4,(IY-$05),E         ; A0D4  FD CB FB E3
        CALL PO,$3405            ; A0D8  E4 05 34
        LD (DE),A                ; A0DB  12
        SET 4,H                  ; A0DC  CB E4
        DB $ED,$E4               ; A0DE  ED E4  invalid ED opcode
        DEC B                    ; A0E0  05
        INC (HL)                 ; A0E1  34
        LD (DE),A                ; A0E2  12
        DB $DD,$E4,$05,$34       ; A0E3  DD E4 05 34  CALL PO,$3405 (non-standard encoding)
        LD (DE),A                ; A0E7  12
        SET 4,(IX+$05),H         ; A0E8  DD CB 05 E4
        SET 4,(IX-$05),H         ; A0EC  DD CB FB E4
        DB $FD,$E4,$05,$34       ; A0F0  FD E4 05 34  CALL PO,$3405 (non-standard encoding)
        LD (DE),A                ; A0F4  12
        SET 4,(IY+$05),H         ; A0F5  FD CB 05 E4
        SET 4,(IY-$05),H         ; A0F9  FD CB FB E4
        PUSH HL                  ; A0FD  E5
        DEC B                    ; A0FE  05
        INC (HL)                 ; A0FF  34
        LD (DE),A                ; A100  12
        SET 4,L                  ; A101  CB E5
        DB $ED,$E5               ; A103  ED E5  invalid ED opcode
        DEC B                    ; A105  05
        INC (HL)                 ; A106  34
        LD (DE),A                ; A107  12
        PUSH IX                  ; A108  DD E5
        DEC B                    ; A10A  05
        INC (HL)                 ; A10B  34
        LD (DE),A                ; A10C  12
        SET 4,(IX+$05),L         ; A10D  DD CB 05 E5
        SET 4,(IX-$05),L         ; A111  DD CB FB E5
        PUSH IY                  ; A115  FD E5
        DEC B                    ; A117  05
        INC (HL)                 ; A118  34
        LD (DE),A                ; A119  12
        SET 4,(IY+$05),L         ; A11A  FD CB 05 E5
        SET 4,(IY-$05),L         ; A11E  FD CB FB E5
        AND $05                  ; A122  E6 05
        INC (HL)                 ; A124  34
        LD (DE),A                ; A125  12
        SET 4,(HL)               ; A126  CB E6
        DB $ED,$E6               ; A128  ED E6  invalid ED opcode
        DEC B                    ; A12A  05
        INC (HL)                 ; A12B  34
        LD (DE),A                ; A12C  12
        DB $DD,$E6,$05           ; A12D  DD E6 05  AND $05 (non-standard encoding)
        INC (HL)                 ; A130  34
        LD (DE),A                ; A131  12
        SET 4,(IX+$05)           ; A132  DD CB 05 E6
        SET 4,(IX-$05)           ; A136  DD CB FB E6
        DB $FD,$E6,$05           ; A13A  FD E6 05  AND $05 (non-standard encoding)
        INC (HL)                 ; A13D  34
        LD (DE),A                ; A13E  12
        SET 4,(IY+$05)           ; A13F  FD CB 05 E6
        SET 4,(IY-$05)           ; A143  FD CB FB E6
        RST $20                  ; A147  E7
        DEC B                    ; A148  05
        INC (HL)                 ; A149  34
        LD (DE),A                ; A14A  12
        SET 4,A                  ; A14B  CB E7
        DB $ED,$E7               ; A14D  ED E7  invalid ED opcode
        DEC B                    ; A14F  05
        INC (HL)                 ; A150  34
        LD (DE),A                ; A151  12
        DB $DD,$E7               ; A152  DD E7  RST $20 (non-standard encoding)
        DEC B                    ; A154  05
        INC (HL)                 ; A155  34
        LD (DE),A                ; A156  12
        SET 4,(IX+$05),A         ; A157  DD CB 05 E7
        SET 4,(IX-$05),A         ; A15B  DD CB FB E7
        DB $FD,$E7               ; A15F  FD E7  RST $20 (non-standard encoding)
        DEC B                    ; A161  05
        INC (HL)                 ; A162  34
        LD (DE),A                ; A163  12
        SET 4,(IY+$05),A         ; A164  FD CB 05 E7
        SET 4,(IY-$05),A         ; A168  FD CB FB E7
        RET PE                   ; A16C  E8
        DEC B                    ; A16D  05
        INC (HL)                 ; A16E  34
        LD (DE),A                ; A16F  12
        SET 5,B                  ; A170  CB E8
        DB $ED,$E8               ; A172  ED E8  invalid ED opcode
        DEC B                    ; A174  05
        INC (HL)                 ; A175  34
        LD (DE),A                ; A176  12
        DB $DD,$E8               ; A177  DD E8  RET PE (non-standard encoding)
        DEC B                    ; A179  05
        INC (HL)                 ; A17A  34
        LD (DE),A                ; A17B  12
        SET 5,(IX+$05),B         ; A17C  DD CB 05 E8
        SET 5,(IX-$05),B         ; A180  DD CB FB E8
        DB $FD,$E8               ; A184  FD E8  RET PE (non-standard encoding)
        DEC B                    ; A186  05
        INC (HL)                 ; A187  34
        LD (DE),A                ; A188  12
        SET 5,(IY+$05),B         ; A189  FD CB 05 E8
        SET 5,(IY-$05),B         ; A18D  FD CB FB E8
        JP (HL)                  ; A191  E9
        DEC B                    ; A192  05
        INC (HL)                 ; A193  34
        LD (DE),A                ; A194  12
        SET 5,C                  ; A195  CB E9
        DB $ED,$E9               ; A197  ED E9  invalid ED opcode
        DEC B                    ; A199  05
        INC (HL)                 ; A19A  34
        LD (DE),A                ; A19B  12
        JP (IX)                  ; A19C  DD E9
        DEC B                    ; A19E  05
        INC (HL)                 ; A19F  34
        LD (DE),A                ; A1A0  12
        SET 5,(IX+$05),C         ; A1A1  DD CB 05 E9
        SET 5,(IX-$05),C         ; A1A5  DD CB FB E9
        JP (IY)                  ; A1A9  FD E9
        DEC B                    ; A1AB  05
        INC (HL)                 ; A1AC  34
        LD (DE),A                ; A1AD  12
        SET 5,(IY+$05),C         ; A1AE  FD CB 05 E9
        SET 5,(IY-$05),C         ; A1B2  FD CB FB E9
        JP PE,$3405              ; A1B6  EA 05 34
        LD (DE),A                ; A1B9  12
        SET 5,D                  ; A1BA  CB EA
        DB $ED,$EA               ; A1BC  ED EA  invalid ED opcode
        DEC B                    ; A1BE  05
        INC (HL)                 ; A1BF  34
        LD (DE),A                ; A1C0  12
        DB $DD,$EA,$05,$34       ; A1C1  DD EA 05 34  JP PE,$3405 (non-standard encoding)
        LD (DE),A                ; A1C5  12
        SET 5,(IX+$05),D         ; A1C6  DD CB 05 EA
        SET 5,(IX-$05),D         ; A1CA  DD CB FB EA
        DB $FD,$EA,$05,$34       ; A1CE  FD EA 05 34  JP PE,$3405 (non-standard encoding)
        LD (DE),A                ; A1D2  12
        SET 5,(IY+$05),D         ; A1D3  FD CB 05 EA
        SET 5,(IY-$05),D         ; A1D7  FD CB FB EA
        EX DE,HL                 ; A1DB  EB
        DEC B                    ; A1DC  05
        INC (HL)                 ; A1DD  34
        LD (DE),A                ; A1DE  12
        SET 5,E                  ; A1DF  CB EB
        DB $ED,$EB               ; A1E1  ED EB  invalid ED opcode
        DEC B                    ; A1E3  05
        INC (HL)                 ; A1E4  34
        LD (DE),A                ; A1E5  12
        DB $DD,$EB               ; A1E6  DD EB  EX DE,HL (non-standard encoding)
        DEC B                    ; A1E8  05
        INC (HL)                 ; A1E9  34
        LD (DE),A                ; A1EA  12
        SET 5,(IX+$05),E         ; A1EB  DD CB 05 EB
        SET 5,(IX-$05),E         ; A1EF  DD CB FB EB
        DB $FD,$EB               ; A1F3  FD EB  EX DE,HL (non-standard encoding)
        DEC B                    ; A1F5  05
        INC (HL)                 ; A1F6  34
        LD (DE),A                ; A1F7  12
        SET 5,(IY+$05),E         ; A1F8  FD CB 05 EB
        SET 5,(IY-$05),E         ; A1FC  FD CB FB EB
        CALL PE,$3405            ; A200  EC 05 34
        LD (DE),A                ; A203  12
        SET 5,H                  ; A204  CB EC
        DB $ED,$EC               ; A206  ED EC  invalid ED opcode
        DEC B                    ; A208  05
        INC (HL)                 ; A209  34
        LD (DE),A                ; A20A  12
        DB $DD,$EC,$05,$34       ; A20B  DD EC 05 34  CALL PE,$3405 (non-standard encoding)
        LD (DE),A                ; A20F  12
        SET 5,(IX+$05),H         ; A210  DD CB 05 EC
        SET 5,(IX-$05),H         ; A214  DD CB FB EC
        DB $FD,$EC,$05,$34       ; A218  FD EC 05 34  CALL PE,$3405 (non-standard encoding)
        LD (DE),A                ; A21C  12
        SET 5,(IY+$05),H         ; A21D  FD CB 05 EC
        SET 5,(IY-$05),H         ; A221  FD CB FB EC
        SET 5,L                  ; A225  CB ED
        DB $ED,$ED               ; A227  ED ED  invalid ED opcode
        DEC B                    ; A229  05
        INC (HL)                 ; A22A  34
        LD (DE),A                ; A22B  12
        SET 5,(IX+$05),L         ; A22C  DD CB 05 ED
        SET 5,(IX-$05),L         ; A230  DD CB FB ED
        SET 5,(IY+$05),L         ; A234  FD CB 05 ED
        SET 5,(IY-$05),L         ; A238  FD CB FB ED
        XOR $05                  ; A23C  EE 05
        INC (HL)                 ; A23E  34
        LD (DE),A                ; A23F  12
        SET 5,(HL)               ; A240  CB EE
        DB $ED,$EE               ; A242  ED EE  invalid ED opcode
        DEC B                    ; A244  05
        INC (HL)                 ; A245  34
        LD (DE),A                ; A246  12
        DB $DD,$EE,$05           ; A247  DD EE 05  XOR $05 (non-standard encoding)
        INC (HL)                 ; A24A  34
        LD (DE),A                ; A24B  12
        SET 5,(IX+$05)           ; A24C  DD CB 05 EE
        SET 5,(IX-$05)           ; A250  DD CB FB EE
        DB $FD,$EE,$05           ; A254  FD EE 05  XOR $05 (non-standard encoding)
        INC (HL)                 ; A257  34
        LD (DE),A                ; A258  12
        SET 5,(IY+$05)           ; A259  FD CB 05 EE
        SET 5,(IY-$05)           ; A25D  FD CB FB EE
        RST $28                  ; A261  EF
        DEC B                    ; A262  05
        INC (HL)                 ; A263  34
        LD (DE),A                ; A264  12
        SET 5,A                  ; A265  CB EF
        DB $ED,$EF               ; A267  ED EF  invalid ED opcode
        DEC B                    ; A269  05
        INC (HL)                 ; A26A  34
        LD (DE),A                ; A26B  12
        DB $DD,$EF               ; A26C  DD EF  RST $28 (non-standard encoding)
        DEC B                    ; A26E  05
        INC (HL)                 ; A26F  34
        LD (DE),A                ; A270  12
        SET 5,(IX+$05),A         ; A271  DD CB 05 EF
        SET 5,(IX-$05),A         ; A275  DD CB FB EF
        DB $FD,$EF               ; A279  FD EF  RST $28 (non-standard encoding)
        DEC B                    ; A27B  05
        INC (HL)                 ; A27C  34
        LD (DE),A                ; A27D  12
        SET 5,(IY+$05),A         ; A27E  FD CB 05 EF
        SET 5,(IY-$05),A         ; A282  FD CB FB EF
        RET P                    ; A286  F0
        DEC B                    ; A287  05
        INC (HL)                 ; A288  34
        LD (DE),A                ; A289  12
        SET 6,B                  ; A28A  CB F0
        DB $ED,$F0               ; A28C  ED F0  invalid ED opcode
        DEC B                    ; A28E  05
        INC (HL)                 ; A28F  34
        LD (DE),A                ; A290  12
        DB $DD,$F0               ; A291  DD F0  RET P (non-standard encoding)
        DEC B                    ; A293  05
        INC (HL)                 ; A294  34
        LD (DE),A                ; A295  12
        SET 6,(IX+$05),B         ; A296  DD CB 05 F0
        SET 6,(IX-$05),B         ; A29A  DD CB FB F0
        DB $FD,$F0               ; A29E  FD F0  RET P (non-standard encoding)
        DEC B                    ; A2A0  05
        INC (HL)                 ; A2A1  34
        LD (DE),A                ; A2A2  12
        SET 6,(IY+$05),B         ; A2A3  FD CB 05 F0
        SET 6,(IY-$05),B         ; A2A7  FD CB FB F0
        POP AF                   ; A2AB  F1
        DEC B                    ; A2AC  05
        INC (HL)                 ; A2AD  34
        LD (DE),A                ; A2AE  12
        SET 6,C                  ; A2AF  CB F1
        DB $ED,$F1               ; A2B1  ED F1  invalid ED opcode
        DEC B                    ; A2B3  05
        INC (HL)                 ; A2B4  34
        LD (DE),A                ; A2B5  12
        DB $DD,$F1               ; A2B6  DD F1  POP AF (non-standard encoding)
        DEC B                    ; A2B8  05
        INC (HL)                 ; A2B9  34
        LD (DE),A                ; A2BA  12
        SET 6,(IX+$05),C         ; A2BB  DD CB 05 F1
        SET 6,(IX-$05),C         ; A2BF  DD CB FB F1
        DB $FD,$F1               ; A2C3  FD F1  POP AF (non-standard encoding)
        DEC B                    ; A2C5  05
        INC (HL)                 ; A2C6  34
        LD (DE),A                ; A2C7  12
        SET 6,(IY+$05),C         ; A2C8  FD CB 05 F1
        SET 6,(IY-$05),C         ; A2CC  FD CB FB F1
        JP P,$3405               ; A2D0  F2 05 34
        LD (DE),A                ; A2D3  12
        SET 6,D                  ; A2D4  CB F2
        DB $ED,$F2               ; A2D6  ED F2  invalid ED opcode
        DEC B                    ; A2D8  05
        INC (HL)                 ; A2D9  34
        LD (DE),A                ; A2DA  12
        DB $DD,$F2,$05,$34       ; A2DB  DD F2 05 34  JP P,$3405 (non-standard encoding)
        LD (DE),A                ; A2DF  12
        SET 6,(IX+$05),D         ; A2E0  DD CB 05 F2
        SET 6,(IX-$05),D         ; A2E4  DD CB FB F2
        DB $FD,$F2,$05,$34       ; A2E8  FD F2 05 34  JP P,$3405 (non-standard encoding)
        LD (DE),A                ; A2EC  12
        SET 6,(IY+$05),D         ; A2ED  FD CB 05 F2
        SET 6,(IY-$05),D         ; A2F1  FD CB FB F2
        DI                       ; A2F5  F3
        DEC B                    ; A2F6  05
        INC (HL)                 ; A2F7  34
        LD (DE),A                ; A2F8  12
        SET 6,E                  ; A2F9  CB F3
        DB $ED,$F3               ; A2FB  ED F3  invalid ED opcode
        DEC B                    ; A2FD  05
        INC (HL)                 ; A2FE  34
        LD (DE),A                ; A2FF  12
        DB $DD,$F3               ; A300  DD F3  DI (non-standard encoding)
        DEC B                    ; A302  05
        INC (HL)                 ; A303  34
        LD (DE),A                ; A304  12
        SET 6,(IX+$05),E         ; A305  DD CB 05 F3
        SET 6,(IX-$05),E         ; A309  DD CB FB F3
        DB $FD,$F3               ; A30D  FD F3  DI (non-standard encoding)
        DEC B                    ; A30F  05
        INC (HL)                 ; A310  34
        LD (DE),A                ; A311  12
        SET 6,(IY+$05),E         ; A312  FD CB 05 F3
        SET 6,(IY-$05),E         ; A316  FD CB FB F3
        CALL P,$3405             ; A31A  F4 05 34
        LD (DE),A                ; A31D  12
        SET 6,H                  ; A31E  CB F4
        DB $ED,$F4               ; A320  ED F4  invalid ED opcode
        DEC B                    ; A322  05
        INC (HL)                 ; A323  34
        LD (DE),A                ; A324  12
        DB $DD,$F4,$05,$34       ; A325  DD F4 05 34  CALL P,$3405 (non-standard encoding)
        LD (DE),A                ; A329  12
        SET 6,(IX+$05),H         ; A32A  DD CB 05 F4
        SET 6,(IX-$05),H         ; A32E  DD CB FB F4
        DB $FD,$F4,$05,$34       ; A332  FD F4 05 34  CALL P,$3405 (non-standard encoding)
        LD (DE),A                ; A336  12
        SET 6,(IY+$05),H         ; A337  FD CB 05 F4
        SET 6,(IY-$05),H         ; A33B  FD CB FB F4
        PUSH AF                  ; A33F  F5
        DEC B                    ; A340  05
        INC (HL)                 ; A341  34
        LD (DE),A                ; A342  12
        SET 6,L                  ; A343  CB F5
        DB $ED,$F5               ; A345  ED F5  invalid ED opcode
        DEC B                    ; A347  05
        INC (HL)                 ; A348  34
        LD (DE),A                ; A349  12
        DB $DD,$F5               ; A34A  DD F5  PUSH AF (non-standard encoding)
        DEC B                    ; A34C  05
        INC (HL)                 ; A34D  34
        LD (DE),A                ; A34E  12
        SET 6,(IX+$05),L         ; A34F  DD CB 05 F5
        SET 6,(IX-$05),L         ; A353  DD CB FB F5
        DB $FD,$F5               ; A357  FD F5  PUSH AF (non-standard encoding)
        DEC B                    ; A359  05
        INC (HL)                 ; A35A  34
        LD (DE),A                ; A35B  12
        SET 6,(IY+$05),L         ; A35C  FD CB 05 F5
        SET 6,(IY-$05),L         ; A360  FD CB FB F5
        OR $05                   ; A364  F6 05
        INC (HL)                 ; A366  34
        LD (DE),A                ; A367  12
        SET 6,(HL)               ; A368  CB F6
        DB $ED,$F6               ; A36A  ED F6  invalid ED opcode
        DEC B                    ; A36C  05
        INC (HL)                 ; A36D  34
        LD (DE),A                ; A36E  12
        DB $DD,$F6,$05           ; A36F  DD F6 05  OR $05 (non-standard encoding)
        INC (HL)                 ; A372  34
        LD (DE),A                ; A373  12
        SET 6,(IX+$05)           ; A374  DD CB 05 F6
        SET 6,(IX-$05)           ; A378  DD CB FB F6
        DB $FD,$F6,$05           ; A37C  FD F6 05  OR $05 (non-standard encoding)
        INC (HL)                 ; A37F  34
        LD (DE),A                ; A380  12
        SET 6,(IY+$05)           ; A381  FD CB 05 F6
        SET 6,(IY-$05)           ; A385  FD CB FB F6
        RST $30                  ; A389  F7
        DEC B                    ; A38A  05
        INC (HL)                 ; A38B  34
        LD (DE),A                ; A38C  12
        SET 6,A                  ; A38D  CB F7
        DB $ED,$F7               ; A38F  ED F7  invalid ED opcode
        DEC B                    ; A391  05
        INC (HL)                 ; A392  34
        LD (DE),A                ; A393  12
        DB $DD,$F7               ; A394  DD F7  RST $30 (non-standard encoding)
        DEC B                    ; A396  05
        INC (HL)                 ; A397  34
        LD (DE),A                ; A398  12
        SET 6,(IX+$05),A         ; A399  DD CB 05 F7
        SET 6,(IX-$05),A         ; A39D  DD CB FB F7
        DB $FD,$F7               ; A3A1  FD F7  RST $30 (non-standard encoding)
        DEC B                    ; A3A3  05
        INC (HL)                 ; A3A4  34
        LD (DE),A                ; A3A5  12
        SET 6,(IY+$05),A         ; A3A6  FD CB 05 F7
        SET 6,(IY-$05),A         ; A3AA  FD CB FB F7
        RET M                    ; A3AE  F8
        DEC B                    ; A3AF  05
        INC (HL)                 ; A3B0  34
        LD (DE),A                ; A3B1  12
        SET 7,B                  ; A3B2  CB F8
        DB $ED,$F8               ; A3B4  ED F8  invalid ED opcode
        DEC B                    ; A3B6  05
        INC (HL)                 ; A3B7  34
        LD (DE),A                ; A3B8  12
        DB $DD,$F8               ; A3B9  DD F8  RET M (non-standard encoding)
        DEC B                    ; A3BB  05
        INC (HL)                 ; A3BC  34
        LD (DE),A                ; A3BD  12
        SET 7,(IX+$05),B         ; A3BE  DD CB 05 F8
        SET 7,(IX-$05),B         ; A3C2  DD CB FB F8
        DB $FD,$F8               ; A3C6  FD F8  RET M (non-standard encoding)
        DEC B                    ; A3C8  05
        INC (HL)                 ; A3C9  34
        LD (DE),A                ; A3CA  12
        SET 7,(IY+$05),B         ; A3CB  FD CB 05 F8
        SET 7,(IY-$05),B         ; A3CF  FD CB FB F8
        LD SP,HL                 ; A3D3  F9
        DEC B                    ; A3D4  05
        INC (HL)                 ; A3D5  34
        LD (DE),A                ; A3D6  12
        SET 7,C                  ; A3D7  CB F9
        DB $ED,$F9               ; A3D9  ED F9  invalid ED opcode
        DEC B                    ; A3DB  05
        INC (HL)                 ; A3DC  34
        LD (DE),A                ; A3DD  12
        LD SP,IX                 ; A3DE  DD F9
        DEC B                    ; A3E0  05
        INC (HL)                 ; A3E1  34
        LD (DE),A                ; A3E2  12
        SET 7,(IX+$05),C         ; A3E3  DD CB 05 F9
        SET 7,(IX-$05),C         ; A3E7  DD CB FB F9
        LD SP,IY                 ; A3EB  FD F9
        DEC B                    ; A3ED  05
        INC (HL)                 ; A3EE  34
        LD (DE),A                ; A3EF  12
        SET 7,(IY+$05),C         ; A3F0  FD CB 05 F9
        SET 7,(IY-$05),C         ; A3F4  FD CB FB F9
        JP M,$3405               ; A3F8  FA 05 34
        LD (DE),A                ; A3FB  12
        SET 7,D                  ; A3FC  CB FA
        DB $ED,$FA               ; A3FE  ED FA  invalid ED opcode
        DEC B                    ; A400  05
        INC (HL)                 ; A401  34
        LD (DE),A                ; A402  12
        DB $DD,$FA,$05,$34       ; A403  DD FA 05 34  JP M,$3405 (non-standard encoding)
        LD (DE),A                ; A407  12
        SET 7,(IX+$05),D         ; A408  DD CB 05 FA
        SET 7,(IX-$05),D         ; A40C  DD CB FB FA
        DB $FD,$FA,$05,$34       ; A410  FD FA 05 34  JP M,$3405 (non-standard encoding)
        LD (DE),A                ; A414  12
        SET 7,(IY+$05),D         ; A415  FD CB 05 FA
        SET 7,(IY-$05),D         ; A419  FD CB FB FA
        EI                       ; A41D  FB
        DEC B                    ; A41E  05
        INC (HL)                 ; A41F  34
        LD (DE),A                ; A420  12
        SET 7,E                  ; A421  CB FB
        DB $ED,$FB               ; A423  ED FB  invalid ED opcode
        DEC B                    ; A425  05
        INC (HL)                 ; A426  34
        LD (DE),A                ; A427  12
        DB $DD,$FB               ; A428  DD FB  EI (non-standard encoding)
        DEC B                    ; A42A  05
        INC (HL)                 ; A42B  34
        LD (DE),A                ; A42C  12
        SET 7,(IX+$05),E         ; A42D  DD CB 05 FB
        SET 7,(IX-$05),E         ; A431  DD CB FB FB
        DB $FD,$FB               ; A435  FD FB  EI (non-standard encoding)
        DEC B                    ; A437  05
        INC (HL)                 ; A438  34
        LD (DE),A                ; A439  12
        SET 7,(IY+$05),E         ; A43A  FD CB 05 FB
        SET 7,(IY-$05),E         ; A43E  FD CB FB FB
        CALL M,$3405             ; A442  FC 05 34
        LD (DE),A                ; A445  12
        SET 7,H                  ; A446  CB FC
        DB $ED,$FC               ; A448  ED FC  invalid ED opcode
        DEC B                    ; A44A  05
        INC (HL)                 ; A44B  34
        LD (DE),A                ; A44C  12
        DB $DD,$FC,$05,$34       ; A44D  DD FC 05 34  CALL M,$3405 (non-standard encoding)
        LD (DE),A                ; A451  12
        SET 7,(IX+$05),H         ; A452  DD CB 05 FC
        SET 7,(IX-$05),H         ; A456  DD CB FB FC
        DB $FD,$FC,$05,$34       ; A45A  FD FC 05 34  CALL M,$3405 (non-standard encoding)
        LD (DE),A                ; A45E  12
        SET 7,(IY+$05),H         ; A45F  FD CB 05 FC
        SET 7,(IY-$05),H         ; A463  FD CB FB FC
        SET 7,L                  ; A467  CB FD
        DB $ED,$FD               ; A469  ED FD  invalid ED opcode
        DEC B                    ; A46B  05
        INC (HL)                 ; A46C  34
        LD (DE),A                ; A46D  12
        SET 7,(IX+$05),L         ; A46E  DD CB 05 FD
        SET 7,(IX-$05),L         ; A472  DD CB FB FD
        SET 7,(IY+$05),L         ; A476  FD CB 05 FD
        SET 7,(IY-$05),L         ; A47A  FD CB FB FD
        CP $05                   ; A47E  FE 05
        INC (HL)                 ; A480  34
        LD (DE),A                ; A481  12
        SET 7,(HL)               ; A482  CB FE
        DB $ED,$FE               ; A484  ED FE  invalid ED opcode
        DEC B                    ; A486  05
        INC (HL)                 ; A487  34
        LD (DE),A                ; A488  12
        DB $DD,$FE,$05           ; A489  DD FE 05  CP $05 (non-standard encoding)
        INC (HL)                 ; A48C  34
        LD (DE),A                ; A48D  12
        SET 7,(IX+$05)           ; A48E  DD CB 05 FE
        SET 7,(IX-$05)           ; A492  DD CB FB FE
        DB $FD,$FE,$05           ; A496  FD FE 05  CP $05 (non-standard encoding)
        INC (HL)                 ; A499  34
        LD (DE),A                ; A49A  12
        SET 7,(IY+$05)           ; A49B  FD CB 05 FE
        SET 7,(IY-$05)           ; A49F  FD CB FB FE
        RST $38                  ; A4A3  FF
        DEC B                    ; A4A4  05
        INC (HL)                 ; A4A5  34
        LD (DE),A                ; A4A6  12
        SET 7,A                  ; A4A7  CB FF
        DB $ED,$FF               ; A4A9  ED FF  invalid ED opcode
        DEC B                    ; A4AB  05
        INC (HL)                 ; A4AC  34
        LD (DE),A                ; A4AD  12
        DB $DD,$FF               ; A4AE  DD FF  RST $38 (non-standard encoding)
        DEC B                    ; A4B0  05
        INC (HL)                 ; A4B1  34
        LD (DE),A                ; A4B2  12
        SET 7,(IX+$05),A         ; A4B3  DD CB 05 FF
        SET 7,(IX-$05),A         ; A4B7  DD CB FB FF
        DB $FD,$FF               ; A4BB  FD FF  RST $38 (non-standard encoding)
        DEC B                    ; A4BD  05
        INC (HL)                 ; A4BE  34
        LD (DE),A                ; A4BF  12
        SET 7,(IY+$05),A         ; A4C0  FD CB 05 FF
        SET 7,(IY-$05),A         ; A4C4  FD CB FB FF
        DB $DD                   ; A4C8  DD  ignored prefix
        DB $DD                   ; A4C9  DD  ignored prefix
        DB $FD                   ; A4CA  FD  ignored prefix
        DB $ED,$DD               ; A4CB  ED DD  invalid ED opcode
