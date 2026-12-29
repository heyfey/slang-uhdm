// IMPLNET (Verilator t_lint_implicit): golden places the implicit net `b`
// at the gate terminal, ours at the continuous assignment
module top(input a, output z);
  assign b = 1'b1;
  or OR0 (nt0, a, b);
  assign z = nt0;
endmodule
