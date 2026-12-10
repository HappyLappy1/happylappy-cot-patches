// duskull_statue_simple.asm, by happylappy
// Removes Duskull as the speaker from the bank, and prevents their portrait from being displayed while using the bank.
// Intended for an EU CoT environment, though skypatch or NA conversion can be done on request.



// All in EU!

.include "symbols.asm"

.if REGION_EU
    .definelabel DuskullSpeciesWord, 0x238ad6c; // 0x238A22C NA
.elseif
    .definelabel DuskullSpeciesWord, 0x238ad6c; // 0x238A22C NA

.definelabel DuskullPreprocessorFlags1, 0x238b880; // 0x238AD14 NA
.definelabel DuskullPreprocessorFlags2, 0x238b8ac; // 0x238AD40 NA
.definelabel DuskullImmediatePreprocessorFlags, 0x238b444; // 0x238A900 NA


.open "overlay15.bin", overlay15_start
    .org DuskullSpeciesWord
    .area 0x4
        // was duskull species id
        .word 0x0; // Setting the portrait species to Null will cause the portrait box to never show up.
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
