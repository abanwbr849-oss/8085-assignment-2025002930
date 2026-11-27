; Name: ابانوب قنوع لطفى مترى
; Student ID: 2025002930
; Section: 5
; Question: Q3 - Count Even and Odd Numbers
;
; The array length N is stored at 2500H.
; The array starts at 2501H.
; The even count is stored at 2600H and the odd count at 2601H.

        LDA 2500H        ; Read the array length
        MOV C, A         ; C holds the number of elements
        LXI H, 2501H     ; HL points to the first element
        MVI D, 00H       ; D is the even counter
        MVI E, 00H       ; E is the odd counter

CHECK:
        MOV A, M         ; Read the current array element
        ANI 01H          ; Check the last bit
        JNZ ODD          ; If it is 1, the number is odd

        INR D            ; Increase the even counter
        JMP NEXT

ODD:
        INR E            ; Increase the odd counter

NEXT:
        INX H            ; Move to the next element
        DCR C            ; One element has been checked
        JNZ CHECK       ; Continue while elements remain

        MOV A, D         ; Get the even count
        STA 2600H        ; Store the even count
        MOV A, E         ; Get the odd count
        STA 2601H        ; Store the odd count
        HLT              ; End of program
