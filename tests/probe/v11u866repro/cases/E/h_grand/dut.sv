package pkg; parameter PP = 7; typedef enum logic [1:0] {Q0, Q1} q_t; endpackage
module low #(parameter R = 1)(input logic a);
  foo u1(.x(R * 2));
endmodule
module mid #(parameter Q = 1)(input logic a);
  low #(.R(Q)) l(.a(a));
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  mid #(.Q(4)) m(.a(a));
endmodule
