// udpAnsiNoIoDecl547: v11u547 attack UA/b03_ansi_reg_init_hdr
primitive tq(output reg q = 1'b0, input t, input clk);
  table
    0 r : ? : -;
    1 r : 0 : 1;
    1 r : 1 : 0;
    ? f : ? : -;
    * ? : ? : -;
  endtable
endprimitive
module dut(input logic t, clk, output wire q);
  tq u0(q, t, clk);
endmodule
