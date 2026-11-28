.nds
.include "symbols.asm"
// custom_default_options, by happylappy.
// Allows customization of the default menu options within a byte-table, without using overlay36, and creating a lot of extra space.
// For use in CoT, though I can make a skypatch for this on request.
  
.open "arm9.bin", arm9_start
    .org InitOptions
    .area 0x50
        push {r0-r3, lr}
        nop; // This seems to be important? Remove at your own risk!
        ldr r0, =OPTIONS
        ldr r1, =DEFAULT_OPTIONS_TABLE
        mov r2, #0x9
        bl MemcpySimple
        pop {r0-r3,pc}
        .pool
    DEFAULT_OPTIONS_TABLE:
        // Change these bytes to match the default options you'd like!
        .byte 0x02; // touch_screen:  Off = 0, Menu Only = 1, Use Anywhere = 2
        .byte 0x01; // bottom_screen:  No map = 0, Clear map = 1, Shaded map = 2
        .byte 0x03; // top_screen:  Controls = 0, Team stats = 1, Text log = 2, Map and team = 3, Job = 4
        .byte 0x01; // grids:  Off = 0, On = 1
        .byte 0x01; // speed:  Regular = 0, Fast = 1
        .byte 0x00; // far_off_pals:  Self = 0, Look = 1
        .byte 0x00; // damage_turn:  No = 0, Yes = 1
        .byte 0x00; // d_pad_attack:  No = 0, Yes = 1
        .byte 0x00; // check_direction:  No = 0, Yes = 1
        .byte 0x00; // frame_type:  Frame type 1 = 0, 2 = 1, 3 = 2, 4 = 3, 5 = 4
        .align 4; // Optional, wastes 3 bytes to four-align.
    INIT_OPTIONS_EXTRA_SPACE:
        .fill 0x50 + InitOptions - INIT_OPTIONS_EXTRA_SPACE, 0xCC
    .endarea

.close
