package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t S = '{a: 2'd2, b: 1'b1};
endpackage
module sub #(parameter p::s_t P = '0) (output logic [2:0] y);
  assign y = P;
endmodule
module dut (output logic [2:0] y);
  localparam p::s_t L = p::S;
  sub #(.P(L)) u (.y(y));
endmodule
