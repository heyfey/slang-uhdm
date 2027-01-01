module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  wire d0; assign #(1 + 2) d0 = 1'b0;
  wire d1; assign #(A + 1) d1 = 1'b0;
  wire d2; assign #(A + B) d2 = 1'b0;
  wire d3; assign #(-A) d3 = 1'b0;
  wire d4; assign #(A > 1 ? 4 : 5) d4 = 1'b0;
  wire d5; assign #({A[1:0], 2'b01}) d5 = 1'b0;
  wire d6; assign #({2{2'b10}}) d6 = 1'b0;
  wire d7; assign #(A << 2) d7 = 1'b0;
  wire d8; assign #(A == 3) d8 = 1'b0;
  wire d9; assign #($clog2(A)) d9 = 1'b0;
  wire d10; assign #($bits(A)) d10 = 1'b0;
  wire d11; assign #($signed(A)) d11 = 1'b0;
  wire d12; assign #($countones(A)) d12 = 1'b0;
  wire d13; assign #(f(A)) d13 = 1'b0;
  wire d14; assign #(A[1:0]) d14 = 1'b0;
  wire d15; assign #(int'(A)) d15 = 1'b0;
  wire d16; assign #(A) d16 = 1'b0;
endmodule
