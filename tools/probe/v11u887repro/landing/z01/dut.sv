// landing 887 z01: parameters whose values are operations, and range bounds that read them
module dut #(parameter A = 3, parameter B = 5, parameter [7:0] C = 8'd9, parameter integer D = 2)
  (input [A+B-1:0] x, output [A*2:0] y, output [C>>1:0] z);
  localparam S = A + B;
  localparam T = A << 2;
  localparam U = (A > B) ? A : B;
  localparam V = $clog2(S);
  localparam W = $bits(C);
  localparam X = -D;
  localparam Y = A == 3;
  wire [S-1:0] w0 = x;
  wire [T:V] w1;
  reg  [U-1:W-8] r0;
  wire [X+4:Y] w2;
  assign y = w0[A*2:0];
  assign z = x[C>>1:0];
endmodule
