


// All in EU!
.definelabel DuskullBankEntryPointHook, 0x238b9f8
.definelabel DuskullBankTextStringImmediate1, 0x238b8e8
.definelabel DuskullBankTextStringImmediate2, 0x238b9a0
.definelabel DuskullBankTextStringImmediate3, 0x238b0a0
.definelabel DuskullBankTextStringImmediate4, 0x238b230
.definelabel DuskullBankTextStringImmediate5, 0x238b3cc
.definelabel DuskullBankTextStringImmediate6, 0x238b418
.definelabel DuskullBankTextStringImmediate7, 0x238b5ac
.definelabel DuskullBankTextStringImmediate8, 0x238b664
.definelabel DuskullBankTextStringImmediate9, 0x238b69c
.definelabel DuskullBankTextStringImmediate10, 0x238b838
.definelabel DuskullBankSetNumMainMenuItemsHook, 0x238b1a4
.nds
.include "symbols.asm"

.open "overlay15.bin", overlay15_start
    .org DuskullBankEntryPointHook
    .area 0x4
        // bl InitDuskullBankStruct
        bl TrySwapDuskullAndStatue
    .endarea
    .org DuskullSpeciesWord
    .area 0x4
        .word 0x0; // Setting the portrait species to Null will cause the portrait box to never show up.
    .endarea

    .org DuskullPreprocessorFlags1
    .area 0x4
        .word 0x1008; // field 0x2000 enables the speaker!
    .endarea

    .org DuskullPreprocessorFlags2
    .area 0x4
        .word 0x1008; // field 0x2000 enables the speaker!
    .endarea
    
    .org DuskullBankTextStringImmediate1
    .area 0x10
        ldr r1, [pc, #0x3C]; // ldr r1, =901
        sub r0, r1, r0; // r0 = r1 - is_withdrawing
        ldr r1, [pc, #0x30]; // Original instruction!
        nop
    .endarea

    .org DuskullBankTextStringImmediate2 
    .area 0x4
        // mov r2, #0x374
        bl GetDuskullMoneySavingsString
    .endarea
    
    .org DuskullBankTextStringImmediate3
    .area 0x4
        // add r2, #0x374; // r2 = #0x375
        bl GetDuskullWelcomeString
    .endarea

    .org DuskullBankTextStringImmediate4
    .area 0x4
        // mov r2, #0x378;
        bl GetDuskullInfoString
    .endarea


    .org DuskullBankTextStringImmediate5
    .area 0x4
        // mov r2, #0x37C
        bl GetDuskullDeepestSorrowString
    .endarea

    .org DuskullBankTextStringImmediate6
    .area 0x4
        // add r2, #0x37C; // r2 = #0x37D
        bl GetDuskullSafeFullString
    .endarea

    .org DuskullBankTextStringImmediate7
    .area 0x8
        // rsb r2, r12, #0x380; // r2 = #0x37F
        // orr r3, #0x80; // moved to ov36
        // lr is currently used as scratch! Need to push it BEFORE we hook!
        push {lr}
        bl GetDuskullDepositCompleteString
    .endarea

    .org DuskullBankTextStringImmediate8
    .area 0x4
        // mov r2, #0x380
        bl GetDuskullCannotCarryMoreString
    .endarea

    .org DuskullBankTextStringImmediate9
    .area 0x4
        // rsb r2, r12, #0x380; // r2 = #0x381
        bl GetDuskullVaultBarrenString
    .endarea


    .org DuskullBankTextStringImmediate10
    .area 0x8
        // rsb r2, r12, #0x384; // r2 = #0x383
        // lr is currently used as scratch! Need to push it BEFORE we hook!
        push {lr}
        bl GetDuskullWithdrawCompleteString
    .endarea

    .org DuskullBankSetNumMainMenuItemsHook
    .area 0x4
        // mov r1, #0x4
        bl GetDuskullMainMenuItemsCount
    .endarea
.close
