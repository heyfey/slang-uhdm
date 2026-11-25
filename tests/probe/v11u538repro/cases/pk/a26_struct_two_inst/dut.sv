package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t S = '{a: 2'd2, b: 1'b1};
  parameter s_t T = '{a: 2'd1, b: 1'b0};
endpackage
module sub #(parameter p::s_t P = '0) (output logic [2:0] y);
  assign y = P;
endmodule
module mid #(parameter p::s_t Q = p::S) (output logic [2:0] y);
  sub #(.P(Q)) u (.y(y));
endmodule
module dut (output logic [2:0] y0, y1);
  mid a (.y(y0));
  mid #(.Q(p::T)) b (.y(y1));
endmodule
