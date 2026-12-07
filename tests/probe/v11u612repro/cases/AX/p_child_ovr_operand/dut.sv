module m #(parameter int A = 5, B = 3) (output int o);
  localparam int P = A -> B;
  assign o = P;
endmodule
module top(output int o);
  m #(.A(0)) u(o);
endmodule
