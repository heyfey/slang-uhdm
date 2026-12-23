// r11u509 G/r14: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
  logic [n_p-1:0] q;
generate
  assign o = a;
  initial q = '0;
  always_comb q = a;
endgenerate
  assign p = q;
endmodule
module top; endmodule
