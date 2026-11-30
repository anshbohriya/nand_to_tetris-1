// Automated CPUEmulator test for Box.hack (K = 53: row 53..72, width 32 px = 2 words)
load Box.hack,
output-file BoxTest.out,
compare-to BoxTest.cmp,
output-list RAM[24576]%D2.6.2 RAM[18079]%D2.6.2 RAM[18080]%D2.6.2 RAM[18081]%D2.6.2 RAM[18768]%D2.6.2 RAM[18769]%D2.6.2 RAM[18770]%D2.6.2;

// Phase 1: no key pressed -> box remains white
set RAM[24576] 0,
repeat 200 { ticktock; }
output;

// Phase 2: key pressed -> black box appears across rows 24..43 with white number 24 inside
set RAM[24576] 65,
repeat 2000 { ticktock; }
output;

// Phase 3: key released -> box clears
set RAM[24576] 0,
repeat 2000 { ticktock; }
output;

// Phase 4: another key pressed -> box appears again
set RAM[24576] 32,
repeat 2000 { ticktock; }
output;
