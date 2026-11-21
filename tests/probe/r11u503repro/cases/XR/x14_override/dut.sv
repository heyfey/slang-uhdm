module sub #(parameter int A = 1, parameter int B = 2)(output int o);
  localparam int C = A ^ B;
  assign o = C;
endmodule
module top(output int o1, output int o2);
  sub #(.A(12)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
