module m #(parameter int A = 5, B = 3, P = A -> B, Q = P + 1) (output int o);
  assign o = Q;
endmodule
module top(output int o, o2);
  m u1(o);
  m #(.P(0)) u2(o2);
endmodule
