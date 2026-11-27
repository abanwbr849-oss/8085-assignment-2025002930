; Name: ابانوب قنوع لطفى مترى
; Student ID: 2025002930
; Section: 5
; Question: Q1 - 8-Bit Addition with Carry
;
; The program reads two 8-bit numbers from 2500H and 2501H.
; It stores the sum at 2502H and the carry at 2503H.

        LDA 2500H        ; Read the first number
        MOV B, A         ; Save it in register B
        LDA 2501H        ; Read the second number
        ADD B            ; Add the two numbers
        STA 2502H        ; Store the 8-bit result

        MVI A, 00H       ; Start with carry result = 00H
        JNC NO_CARRY     ; If there is no carry, skip INR
        INR A            ; Carry happened, so make the result 01H

NO_CARRY:
        STA 2503H        ; Store the carry result
        HLT              ; End of program
