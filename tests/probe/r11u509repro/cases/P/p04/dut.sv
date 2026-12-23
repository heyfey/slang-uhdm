// r11u509 P/p04: processes in an explicit generate region
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut(input c, input [1:0] a, output reg [1:0] q, output reg [1:0] r);
generate
  always @(posedge c) q <= a;
  always @(posedge c) r <= a;
endgenerate
endmodule
