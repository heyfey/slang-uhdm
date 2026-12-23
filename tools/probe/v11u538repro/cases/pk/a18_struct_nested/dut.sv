package p;
  typedef struct packed { logic b; logic c; } n_t;
  typedef struct packed { logic [1:0] a; n_t n; } s_t;
  parameter s_t S = '{a: 2'd1, n: '{b: 1'b1, c: 1'b0}};
endpackage
module sub #(parameter p::s_t P = '0) (output logic [3:0] y);
  assign y = P;
endmodule
module dut #(parameter p::s_t Q = p::S) (output logic [3:0] y);
  sub #(.P(Q)) u (.y(y));
endmodule
