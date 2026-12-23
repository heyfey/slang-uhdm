package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t A [2] = '{'{a: 2'd1, b: 1'b1}, '{a: 2'd2, b: 1'b0}};
endpackage
module sub #(parameter p::s_t P [2] = '{default: '0}) (output logic [2:0] y);
  assign y = P[1];
endmodule
module dut (output logic [2:0] y);
  sub #(.P(p::A)) u (.y(y));
endmodule
