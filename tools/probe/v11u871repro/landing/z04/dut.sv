// landing 871 z04: range bounds that fold over parameters and unsized based literals
module top ();
  parameter W = 8;
  parameter N = 'd4;
  wire [W + 'h1 - 1:0] a;
  wire [N * 2 + 'b1:0] b;
  reg  [W - 'd1:'b0] c;
  wire [(W > 4 ? W : 'h4) - 1:0] d;
endmodule
