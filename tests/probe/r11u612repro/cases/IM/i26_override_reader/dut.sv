module c #(parameter int A = 1, parameter int P = A -> 0)(output int o);
  localparam int Q = P + 1;
  assign o = Q;
endmodule
module top(output int o1, o2);
  c u1(.o(o1));
  c #(.P(1)) u2(.o(o2));
endmodule
