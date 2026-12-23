module c #(parameter int P = 1 -> 0)(output int o);
  assign o = P;
endmodule
module top(output int o1, o2);
  c u1(.o(o1));
  c #(.P(1)) u2(.o(o2));
endmodule
