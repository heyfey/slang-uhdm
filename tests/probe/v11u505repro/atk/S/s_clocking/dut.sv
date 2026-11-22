// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: clocking block skews with time literals and 1step in a 1ps module)
`timescale 1ps/1fs
module top;
  logic clk, a, b;
  clocking cb @(posedge clk);
    default input #1step output #1.5ns;
    input #2ns a;
    output b;
  endclocking
endmodule
