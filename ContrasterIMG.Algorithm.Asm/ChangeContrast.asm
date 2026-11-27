.code

; void changeContrastAsm(
;     uint8_t* pixels,        ; RCX
;     int img_width,          ; RDX
;     int img_height,         ; R8
;     double contrast,        ; XMM3
;     int* local_progress,    ; [RSP + 40] przed prologiem -> [RBP + 48] po push rbp
;     int start_row,          ; [RSP + 48] przed prologiem -> [RBP + 56] po push rbp
;     int end_row             ; [RSP + 56] przed prologiem -> [RBP + 64] po push rbp
; )
changeContrastAsm proc frame
    push rbp
    .pushreg rbp
    mov rbp, rsp
    .setframe rbp, 0
    .endprolog

    ; Sprawdzenie czy pixels != nullptr
    test rcx, rcx
    jz done

    ; Pobranie argumentow 5, 6, 7 ze stosu
    mov r10, [rbp + 48]     ; r10 = local_progress (int*)
    mov r11d, [rbp + 56]    ; r11d = start_row (int)
    mov eax, [rbp + 64]     ; eax = end_row (int)

    ; Tymczasowy szkielet: wpisuje 0 do *local_progress (jesli wskaznik nie jest null)
    test r10, r10
    jz done
    mov dword ptr [r10], 0

done:
    pop rbp
    ret
changeContrastAsm endp

end