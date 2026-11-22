// r11u509 P/p03: processes in an explicit generate region
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut(input c, input [1:0] a, output reg [1:0] q);
generate
  integer i;
  always @(posedge c) q <= a;
endgenerate
endmodule
