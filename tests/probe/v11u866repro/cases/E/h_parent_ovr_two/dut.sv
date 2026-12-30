package pkg; parameter PP = 7; typedef enum logic [1:0] {Q0, Q1} q_t; endpackage
module mid #(parameter Q = 1)(input logic a);
  foo u1(.x(Q + 1));
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  mid #(.Q(3)) m1(.a(a));
  mid #(.Q(5)) m2(.a(a));
endmodule
