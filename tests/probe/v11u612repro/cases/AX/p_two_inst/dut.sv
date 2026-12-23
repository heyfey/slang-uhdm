module m #(parameter int A = 5, B = 3) (output int o);
  localparam int P = A === B;
  assign o = P;
endmodule
module top(output int o1, o2);
  m u1(o1);
  m #(.B(5)) u2(o2);
endmodule
