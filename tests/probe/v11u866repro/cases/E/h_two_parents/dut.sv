package pkg; parameter PP = 7; typedef enum logic [1:0] {Q0, Q1} q_t; endpackage
module m1(input logic a);
  parameter P = 3;
  foo u1(.x(P));
endmodule
module m2(input logic a);
  foo u1(.x(a));
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  m1 i1(.a(a));
  m2 i2(.a(a));
endmodule
