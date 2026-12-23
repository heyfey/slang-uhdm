// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: procedural delays, gate delays and net delays in a 1ps module)
`timescale 1ps/1fs
module top;
  logic a, b, c;
  wire #3ns w = a;
  and #(1.5ns) g1(c, a, b);
  initial begin
    #5ns a = 1;
    #(2.5ns) b = 0;
    a = #1ns 0;
  end
endmodule
