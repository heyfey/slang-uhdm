// pass 785 grid U: a module-scope ternary arm folded at a whole-signal Lhs (pair of s01)
module m #(parameter bit P = 1) ();
  logic [7:0] arr;
  assign arr = (P) ? $clog2(33) : 7;
endmodule
module top;
  m u_a();
endmodule
