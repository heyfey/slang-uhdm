module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  logic [31:0] v0 = 1 + 2;
  logic [31:0] v1 = A + 1;
  logic [31:0] v2 = A + B;
  logic [31:0] v3 = -A;
  logic [31:0] v4 = A > 1 ? 4 : 5;
  logic [31:0] v5 = {A[1:0], 2'b01};
  logic [31:0] v6 = {2{2'b10}};
  logic [31:0] v7 = A << 2;
  logic [31:0] v8 = A == 3;
  logic [31:0] v9 = $clog2(A);
  logic [31:0] v10 = $bits(A);
  logic [31:0] v11 = $signed(A);
  logic [31:0] v12 = $countones(A);
  logic [31:0] v13 = f(A);
  logic [31:0] v14 = A[1:0];
  logic [31:0] v15 = int'(A);
  logic [31:0] v16 = A;
endmodule
