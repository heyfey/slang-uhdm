module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  logic c0; always_comb case (sel) 1 + 2: c0 = 1; default: c0 = 0; endcase
  logic c1; always_comb case (sel) A + 1: c1 = 1; default: c1 = 0; endcase
  logic c2; always_comb case (sel) A + B: c2 = 1; default: c2 = 0; endcase
  logic c3; always_comb case (sel) -A: c3 = 1; default: c3 = 0; endcase
  logic c4; always_comb case (sel) A > 1 ? 4 : 5: c4 = 1; default: c4 = 0; endcase
  logic c5; always_comb case (sel) {A[1:0], 2'b01}: c5 = 1; default: c5 = 0; endcase
  logic c6; always_comb case (sel) {2{2'b10}}: c6 = 1; default: c6 = 0; endcase
  logic c7; always_comb case (sel) A << 2: c7 = 1; default: c7 = 0; endcase
  logic c8; always_comb case (sel) A == 3: c8 = 1; default: c8 = 0; endcase
  logic c9; always_comb case (sel) $clog2(A): c9 = 1; default: c9 = 0; endcase
  logic c10; always_comb case (sel) $bits(A): c10 = 1; default: c10 = 0; endcase
  logic c11; always_comb case (sel) $signed(A): c11 = 1; default: c11 = 0; endcase
  logic c12; always_comb case (sel) $countones(A): c12 = 1; default: c12 = 0; endcase
  logic c13; always_comb case (sel) f(A): c13 = 1; default: c13 = 0; endcase
  logic c14; always_comb case (sel) A[1:0]: c14 = 1; default: c14 = 0; endcase
  logic c15; always_comb case (sel) int'(A): c15 = 1; default: c15 = 0; endcase
  logic c16; always_comb case (sel) A: c16 = 1; default: c16 = 0; endcase
endmodule
