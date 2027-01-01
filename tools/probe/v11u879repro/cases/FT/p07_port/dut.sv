module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  sub s0(.i(1 + 2));
  sub s1(.i(A + 1));
  sub s2(.i(A + B));
  sub s3(.i(-A));
  sub s4(.i(A > 1 ? 4 : 5));
  sub s5(.i({A[1:0], 2'b01}));
  sub s6(.i({2{2'b10}}));
  sub s7(.i(A << 2));
  sub s8(.i(A == 3));
  sub s9(.i($clog2(A)));
  sub s10(.i($bits(A)));
  sub s11(.i($signed(A)));
  sub s12(.i($countones(A)));
  sub s13(.i(f(A)));
  sub s14(.i(A[1:0]));
  sub s15(.i(int'(A)));
  sub s16(.i(A));
endmodule
