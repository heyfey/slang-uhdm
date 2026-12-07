module c #(parameter int A = 1, parameter int B = 0)(output int o);
  localparam int P = A -> B;
  assign o = P;
endmodule
module top(output int o1, o2);
  c u1(.o(o1));
  c #(.A(0)) u2(.o(o2));
endmodule
