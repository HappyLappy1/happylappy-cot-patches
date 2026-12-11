.align 4
// duskull_statue_hotswap, by happylappy
// If "$DUNGEON_ENTER_INDEX[0]" is enabled, change the duskull menu to use new text strings, menu data, and hide the portrait/speaker.
// This patch may require detailed configuration, though it is far more customizable than the simple variant. Feel free to reach out with questions!
// Intended for an EU CoT environment, though skypatch or NA conversion can be done on request.

//.include "symbols.asm"




DUSKULL_STATUE_TEXT_STRINGS_START = 8737; // Should read new strings from the start of the old pokemon names block (which is empty if ExpandPokeList is applied)

OV_15_DUSKULL_BANK_REGION_IS_EU_S = (overlay15_start == 0x238AC80);

// EU & NA known:
// EU Offsets on the left, NA offsets on the right. 
DuskullSpeciesWord = (0x238ad6c * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0x238A22C * !OV_15_DUSKULL_BANK_REGION_IS_EU_S);
DuskullPortraitAssign = (0x0238AD54 * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0x0238A214 * !OV_15_DUSKULL_BANK_REGION_IS_EU_S);
DuskullPreprocessorFlags1 = (0x238b880 * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0x238AD14 * !OV_15_DUSKULL_BANK_REGION_IS_EU_S);
DuskullPreprocessorFlags2 = (0x238b8ac * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0x238AD40 * !OV_15_DUSKULL_BANK_REGION_IS_EU_S);
DuskullImmediatePreprocessorFlags = (0x238b444 * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0x238A900 * !OV_15_DUSKULL_BANK_REGION_IS_EU_S);


// Only EU known
MONEY_WINDOW_STR = 0x238b9d0;
HOW_MAY_I_HELP_POOR_STR = 0x238b888;
HOW_MAY_I_HELP_RICH_STR = 0x238b88c;

SEE_YOU_SOON_POOR_STR = 0x238b8b0;
SEE_YOU_SOON_RICH_STR = 0x238b8b4;
YOU_WISH_TO_CANCEL_STR = 0x238b8bc;
HOW_MUCH_TO_DEPOSIT_STR = 0x238b8c4;
HOW_MUCH_TO_WITHDRAW_STR = 0x238b8dc;
BANK_WITHDRAW_STORE_STR = 0x238b92c;

TrySwapDuskullAndStatue:
    push {lr}
    mov r0, #0x0
    mov r1, #0x50; // DUNGEON_ENTER_INDEX, change as you see fit.
    mov r2, #0x0; // DUNGEON_ENTER_INDEX[0], change as you see fit.
    bl LoadScriptVariableValueAtIndex
    add r0, #0x1; // r0 is now either 1 or 2.
    ldr r3, =DUSKULL_BANK_CHANGED_WORD_LIST
    TrySwapDuskullAndStatueLoopStart:
        ldr r1, [r3, #0x0]
        ldr r2, [r3, r0, lsl #0x2]
        cmp r1, #0x0
        beq TrySwapDuskullAndStatueLoopBreak
        str r2, [r1]
        add r3, #0xC
        b TrySwapDuskullAndStatueLoopStart
TrySwapDuskullAndStatueLoopBreak:
    bl InitDuskullBankStruct
    pop {pc}


GetDuskullMainMenuItemsCount:
    ldr r1, [pc, #0x0]
    bx lr

DUSKULL_MAIN_MENU_ITEM_COUNT:
    .word 4

GetDuskullMoneySavingsString:
    ldr r2, [pc]
    bx lr
SAVINGS_WINDOW_STR:
    .word 884;

GetDuskullWelcomeString:
    ldr r2, [pc]
    bx lr
WELCOME_STR:
    .word 885;

GetDuskullInfoString:
    ldr r2, [pc]
    bx lr
INFO_STR:
    .word 888;

GetDuskullDeepestSorrowString:
    ldr r2, [pc]
    bx lr
DEEPEST_SORROW_STR:
    .word 892;

GetDuskullSafeFullString:
    ldr r2, [pc]
    bx lr
SAFE_FULL_STR:
    .word 893;

GetDuskullDepositCompleteString:
    orr r3, r3, #0x80; // original replaced instruction
    ldr r2, [pc]
    b WhyDoYouUselrAsScratchChunsoft
WILL_REST_IN_PEACE_STR:
    .word 895;

GetDuskullCannotCarryMoreString:
    ldr r2, [pc]
    bx lr
NOT_A_GHOST_OF_A_CHANCE_STR:
    .word 896;

GetDuskullVaultBarrenString:
    ldr r2, [pc]
    bx lr
YOUR_VAULT_IS_BARREN_STR:
    .word 897;

GetDuskullWithdrawCompleteString:
    orr r3, #0x80; // original replaced instruction
    ldr r2, [pc]
    b WhyDoYouUselrAsScratchChunsoft
OK_HERE_IT_IS_STR:
    .word 899;


WhyDoYouUselrAsScratchChunsoft:
    str lr, [pc, #0x8]; // copy lr to LR_RETURN_ADDR_DUSKULL_WHY
    pop {lr}
    ldr pc, [pc, #0x0]; // paste LR_RETURN_ADDR_DUSKULL_WHY into pc
    mov r11, r11

LR_RETURN_ADDR_DUSKULL_WHY:
    .word 0x0

.pool


// This is a list of addresses which need alteration when toggling between "duskull mode" and "statue mode". Feel free 
DUSKULL_BANK_CHANGED_WORD_LIST:
    // Address, 
        // Duskull Value, Statue Value
    .word DuskullSpeciesWord;
        .word 0x183, 0x0; // species for portrait (0 = No portrait)
    .word DuskullPortraitAssign; // Instruction to either bl to 
        .word (0xEBF2930A * OV_15_DUSKULL_BANK_REGION_IS_EU_S) + (0xEBF2951D * !OV_15_DUSKULL_BANK_REGION_IS_EU_S)
        nop
    .word DuskullPreprocessorFlags1
        .word 0x3008, 0x1008; // 0x2000 = show speaker
    .word DuskullPreprocessorFlags2
        .word 0x3018, 0x1008; // 0x2000 = show speaker
    .word BANK_MAIN_MENU_ITEMS; // "Store"
        .word 879, DUSKULL_STATUE_TEXT_STRINGS_START+0;
    .word BANK_MAIN_MENU_ITEMS+0x8; // "Take"
        .word 880, DUSKULL_STATUE_TEXT_STRINGS_START+1
    .word BANK_MAIN_MENU_ITEMS+0x10; // "Info" (Changed to "Cancel" for statue)
        .word 881, DUSKULL_STATUE_TEXT_STRINGS_START+2; // Unused if the menu cuts this option out...
    .word BANK_MAIN_MENU_ITEMS+0x14; // Menu item for selecting "Info" (changed to menu item for "Cancel" for statue)
        .word 4, 1
    .word BANK_MAIN_MENU_ITEMS+0x18; // "Cancel" (Changed to end of list for statue) 
        .word 882, 0
    .word DUSKULL_MAIN_MENU_ITEM_COUNT; // Number of items in the duskull main menu!
        .word 4, 3;
    .word MONEY_WINDOW_STR; // "Money: [CS:G][bank:0][CR]"
        .word 883, 883; // Optionally DUSKULL_STATUE_TEXT_STRINGS_START+3
    .word SAVINGS_WINDOW_STR; // "Money: [CS:G][bank:0][CR]"
        .word 884, 884; // Optionally DUSKULL_STATUE_TEXT_STRINGS_START+4
    .word WELCOME_STR; // "Welcome to [kind:] Bank!"
        .word 885, DUSKULL_STATUE_TEXT_STRINGS_START+5;
    .word HOW_MAY_I_HELP_POOR_STR; // " How may I help? Hee-hee..."
        .word 886, DUSKULL_STATUE_TEXT_STRINGS_START+6;
    .word HOW_MAY_I_HELP_RICH_STR; // " Your balance is X, how may I serve you?"
        .word 887, DUSKULL_STATUE_TEXT_STRINGS_START+7;
    .word INFO_STR; // Duskull info blurb (Menu above was configured to hide that option outright)
        .word 888, DUSKULL_STATUE_TEXT_STRINGS_START+8;
    .word SEE_YOU_SOON_POOR_STR; // " I look forward to your next visit!"
        .word 889, DUSKULL_STATUE_TEXT_STRINGS_START+9;
    .word SEE_YOU_SOON_RICH_STR; // " I look forward to your next visit!" (Same dialogue, different text string!)
        .word 890, DUSKULL_STATUE_TEXT_STRINGS_START+10;
    .word YOU_WISH_TO_CANCEL_STR; // " You wish to cancel? Alright."
        .word 891, DUSKULL_STATUE_TEXT_STRINGS_START+11;
    .word DEEPEST_SORROW_STR; // " Deepest sorrow. You have no money!"
        .word 892, DUSKULL_STATUE_TEXT_STRINGS_START+12;
    .word SAFE_FULL_STR; // " What a vast stash of money you have! Our safe is about to burst!"
        .word 893, DUSKULL_STATUE_TEXT_STRINGS_START+13;
    .word HOW_MUCH_TO_DEPOSIT_STR; // " How much do you want to deposit?"
        .word 894, DUSKULL_STATUE_TEXT_STRINGS_START+14;
    .word WILL_REST_IN_PEACE_STR; // " X! It will rest here in peace. Forever if you wish!"
        .word 895, DUSKULL_STATUE_TEXT_STRINGS_START+15;
    .word NOT_A_GHOST_OF_A_CHANCE_STR; // " You cant carry any more! Theres not a ghost of a chance!"
        .word 896, DUSKULL_STATUE_TEXT_STRINGS_START+16;
    .word YOUR_VAULT_IS_BARREN_STR; // " Im sorry to say that you have no money here. Your vault is barren!"
        .word 897, DUSKULL_STATUE_TEXT_STRINGS_START+17;
    .word HOW_MUCH_TO_WITHDRAW_STR; // " How much will you withdraw?"
        .word 898, DUSKULL_STATUE_TEXT_STRINGS_START+18;
    .word OK_HERE_IT_IS_STR; // " [CS:G][gold_left:0][CR][M:S0]? OK, here it is!"
        .word 899, DUSKULL_STATUE_TEXT_STRINGS_START+19;
    // Note: string 900 and DUSKULL_STATUE_TEXT_STRINGS_START+20 are handled together, and only require swapping out string 901.
    .word BANK_WITHDRAW_STORE_STR; // "Deposit?" (900) and "Withdraw?" (901) (must be adjacent!)
        .word 901, DUSKULL_STATUE_TEXT_STRINGS_START+21;
    .word DuskullImmediatePreprocessorFlags; // This is cursed af, and I do NOT care!
        add r1, r12, #0x3000; // ASM instruction to use for normal duskull, copied to address
        add r1, r12, #0x1000; // ASM instruction to use for duskull statue, copied to address
DUSKULL_BANK_CHANGED_WORD_LIST_END:
    .word 0x0; // Used to detect the end of the table!