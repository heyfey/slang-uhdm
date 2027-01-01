module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  logic [31:0] q0; always_comb q0 = 1 + 2;
  logic [31:0] q1; always_comb q1 = A + 1;
  logic [31:0] q2; always_comb q2 = A + B;
  logic [31:0] q3; always_comb q3 = -A;
  logic [31:0] q4; always_comb q4 = A > 1 ? 4 : 5;
  logic [31:0] q5; always_comb q5 = {A[1:0], 2'b01};
  logic [31:0] q6; always_comb q6 = {2{2'b10}};
  logic [31:0] q7; always_comb q7 = A << 2;
  logic [31:0] q8; always_comb q8 = A == 3;
  logic [31:0] q9; always_comb q9 = $clog2(A);
  logic [31:0] q10; always_comb q10 = $bits(A);
  logic [31:0] q11; always_comb q11 = $signed(A);
  logic [31:0] q12; always_comb q12 = $countones(A);
  logic [31:0] q13; always_comb q13 = f(A);
  logic [31:0] q14; always_comb q14 = A[1:0];
  logic [31:0] q15; always_comb q15 = int'(A);
  logic [31:0] q16; always_comb q16 = A;
endmodule
