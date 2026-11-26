// udpAnsiNoIoDecl547: v11u547 attack UA/b02_nonansi_seq_initial_ctl
primitive dff_u(q, d, clk);
  output q;
  reg q;
  input d, clk;
  initial q = 1'b1;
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
