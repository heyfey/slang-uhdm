int shared = 5;
logic [3:0] other;
module a #(parameter int P = 1) (output int q);
  initial q = shared + P;
endmodule
module b(output int q);
  always_comb q = shared + int'(other);
endmodule
module top(output int o1, output int o2);
  a #(.P(2)) ua(.q(o1));
  b ub(.q(o2));
  a #(.P(3)) ua2(.q());
endmodule
