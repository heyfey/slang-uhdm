module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  wire [31:0] n0 = 1 + 2;
  wire [31:0] n1 = A + 1;
  wire [31:0] n2 = A + B;
  wire [31:0] n3 = -A;
  wire [31:0] n4 = A > 1 ? 4 : 5;
  wire [31:0] n5 = {A[1:0], 2'b01};
  wire [31:0] n6 = {2{2'b10}};
  wire [31:0] n7 = A << 2;
  wire [31:0] n8 = A == 3;
  wire [31:0] n9 = $clog2(A);
  wire [31:0] n10 = $bits(A);
  wire [31:0] n11 = $signed(A);
  wire [31:0] n12 = $countones(A);
  wire [31:0] n13 = f(A);
  wire [31:0] n14 = A[1:0];
  wire [31:0] n15 = int'(A);
  wire [31:0] n16 = A;
endmodule
