package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t S = '{2'd1, 1'b0};
endpackage
module sub #(parameter p::s_t P = '0) (output logic [2:0] y);
  assign y = P;
endmodule
module dut #(parameter p::s_t Q = p::S) (output logic [2:0] y);
  sub #(.P(Q)) u (.y(y));
endmodule
