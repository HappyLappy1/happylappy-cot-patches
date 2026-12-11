// duskull_statue_simple.asm, by happylappy
// Removes Duskull as the speaker from the bank, and prevents their portrait from being displayed while using the bank.
// Intended for a CoT environment, though skypatch or NA conversion can be done on request.


.nds
.include "symbols.asm"

// Should be able to check the region by the overlay start address.
.definelabel REGION_IS_EU, (overlay15_start == 0x238AC80)

// EU Offsets on the left, NA offsets on the right. 
.definelabel DuskullSpeciesWord, (0x238ad6c * REGION_IS_EU) + (0x238A22C * !REGION_IS_EU)
.definelabel DuskullPortraitAssign, (0x0238AD54 * REGION_IS_EU) + (0x0238A214 * !REGION_IS_EU) 
.definelabel DuskullPreprocessorFlags1, (0x238b880 * REGION_IS_EU) + (0x238AD14 * !REGION_IS_EU)
.definelabel DuskullPreprocessorFlags2, (0x238b8ac * REGION_IS_EU) + (0x238AD40 * !REGION_IS_EU)
.definelabel DuskullImmediatePreprocessorFlags, (0x238b444 * REGION_IS_EU) + (0x238A900 * !REGION_IS_EU)

.open "overlay15.bin", overlay15_start
    .org DuskullSpeciesWord
    .area 0x4
        // was duskull species id
        .word 0x0; // Setting the portrait species to Null will cause the portrait box to never show up.
    .endarea

    .org DuskullPortraitAssign
    .area 0x4
        // bl ShowPortraitInPortraitBox
        nop
    .endarea
        
    .org DuskullPreprocessorFlags1
    .area 0x4
        // was 0x3008
        .word 0x1008; // field 0x2000 enables the speaker!
    .endarea

    .org DuskullPreprocessorFlags2
    .area 0x4
        // was 0x3018
        .word 0x1018; // field 0x2000 enables the speaker!
    .endarea

    .org DuskullImmediatePreprocessorFlags
    .area 0x4
        // add r1, r12, #0x3000; // speaker, baaaaad!
        add r1, r12, #0x1000;
    .endarea
.close
