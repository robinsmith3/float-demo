; float_demo.s — tiny demo: π + e ≈ 5.85987, exits with truncated integer 5
; Assemble: as -o float_demo.o float_demo.s
; Link:     ld -o float_demo float_demo.o -lSystem \
;              -syslibroot `xcrun -sdk macosx --show-sdk-path` \
;              -e _start -arch arm64
; Run:      ./float_demo ; echo $?   → should print 5

.global _start
.align 4

_start:
    ; Load π and e from literal pool section
    adrp    x0, pi_literal
    add     x0, x0, :lo12:pi_literal
    ldr     d1, [x0]                    ; d1 = π

    adrp    x0, e_literal
    add     x0, x0, :lo12:e_literal
    ldr     d2, [x0]                    ; d2 = e

    ; Floating-point addition (FP/SIMD unit)
    fadd    d0, d1, d2                  ; d0 = π + e ≈ 5.859874...

    ; Convert double to signed 64-bit integer (truncate toward zero)
    fcvtzs  x0, d0                      ; x0 ≈ 5

    ; Exit with code = 5
    mov     x16, #1
    svc     #0x80

; ────────────────────────────────────────────────
; Floating-point constants in dedicated 8-byte aligned section
; ────────────────────────────────────────────────

.section __TEXT,__literal8,8byte_literals

    .align 3
pi_literal:
    .double 3.141592653589793

    .align 3
e_literal:
    .double 2.718281828459045
