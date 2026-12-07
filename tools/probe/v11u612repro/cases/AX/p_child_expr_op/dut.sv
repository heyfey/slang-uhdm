module m #(parameter int P = 1) (output int o);
  assign o = P;
endmodule
module top(output int o);
  localparam int A = 5, B = 3;
  m #(.P(A -> B)) u(o);
endmodule
