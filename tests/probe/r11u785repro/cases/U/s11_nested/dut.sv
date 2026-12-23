// pass 785 grid U: a module-scope ternary arm folded at a select Lhs
module m #(parameter bit P = 1) ();
  logic [7:0] arr[2];
  assign arr[0] = (P) ? ((P != 0) ? $clog2(33) : 32'd1) : 7;
endmodule
module top;
  m u_a();
endmodule
