// udpAnsiNoIoDecl547: v11u547 attack UA/b01_ansi_seq_initial
primitive dff_u(output reg q, input d, input clk);
  initial q = 1'b0;
  table
    0 r : ? : 0;
    1 r : ? : 1;
    ? f : ? : -;
    * ? : ? : -;
  endtable
endprimitive
module dut(input logic d, clk, output wire q);
  dff_u u0(q, d, clk);
endmodule
