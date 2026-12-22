// pass 785 grid U: a module-scope ternary arm folded at a select Lhs, two instances
module m #(parameter bit P = 1) ();
  logic [7:0] arr[2];
  assign arr[0] = (P) ? $clog2(33) : 7;
endmodule
module top;
  m u_a();
  m #(.P(0)) u_b();
endmodule
