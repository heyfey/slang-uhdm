// pass 785 grid U: a module-scope ternary arm folded at a select Lhs
module m #(parameter bit P = 1) ();
  logic [7:0] arr[2];
  assign arr[0] = (P) ? (32'd2 inside {32'd1, 32'd2}) : 7;
endmodule
module top;
  m u_a();
endmodule
