module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  logic [1 + 2:0] r0;
  logic [A + 1:0] r1;
  logic [A + B:0] r2;
  logic [-A:0] r3;
  logic [A > 1 ? 4 : 5:0] r4;
  logic [{A[1:0], 2'b01}:0] r5;
  logic [{2{2'b10}}:0] r6;
  logic [A << 2:0] r7;
  logic [A == 3:0] r8;
  logic [$clog2(A):0] r9;
  logic [$bits(A):0] r10;
  logic [$signed(A):0] r11;
  logic [$countones(A):0] r12;
  logic [f(A):0] r13;
  logic [A[1:0]:0] r14;
  logic [int'(A):0] r15;
  logic [A:0] r16;
endmodule
