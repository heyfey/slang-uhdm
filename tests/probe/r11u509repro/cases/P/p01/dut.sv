// r11u509 P/p01: processes in an explicit generate region
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut(input c, input [1:0] a, output [1:0] o, output reg [1:0] q);
generate
  always @(posedge c) q <= a;
  assign o = a;
endgenerate
endmodule
