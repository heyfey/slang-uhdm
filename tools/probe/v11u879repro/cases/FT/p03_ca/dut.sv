module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  wire [31:0] w0; assign w0 = 1 + 2;
  wire [31:0] w1; assign w1 = A + 1;
  wire [31:0] w2; assign w2 = A + B;
  wire [31:0] w3; assign w3 = -A;
  wire [31:0] w4; assign w4 = A > 1 ? 4 : 5;
  wire [31:0] w5; assign w5 = {A[1:0], 2'b01};
  wire [31:0] w6; assign w6 = {2{2'b10}};
  wire [31:0] w7; assign w7 = A << 2;
  wire [31:0] w8; assign w8 = A == 3;
  wire [31:0] w9; assign w9 = $clog2(A);
  wire [31:0] w10; assign w10 = $bits(A);
  wire [31:0] w11; assign w11 = $signed(A);
  wire [31:0] w12; assign w12 = $countones(A);
  wire [31:0] w13; assign w13 = f(A);
  wire [31:0] w14; assign w14 = A[1:0];
  wire [31:0] w15; assign w15 = int'(A);
  wire [31:0] w16; assign w16 = A;
endmodule
