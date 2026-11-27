; Name: ابانوب قنوع لطفى مترى
; Student ID: 2025002930
; Section: 5
; Question: Q2 - 1's and 2's Complement
;
; The input number is stored at 2500H.
; The 1's complement is stored at 2501H.
; The 2's complement is stored at 2502H.

        LDA 2500H        ; Read the input number
        CMA              ; Get the 1's complement
        STA 2501H        ; Store the 1's complement

        ADI 01H          ; Add 1 to get the 2's complement
        STA 2502H        ; Store the 2's complement
        HLT              ; End of program
