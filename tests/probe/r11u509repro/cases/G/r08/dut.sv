// r11u509 G/r08: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
  logic [n_p-1:0] q;
generate
  logic [n_p-1:0] w;
  assign w = a;
  assign o = w;
endgenerate
  assign p = a;
endmodule
module top; endmodule
