package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t S = '{a: 2'd2, b: 1'b1};
endpackage
module sub #(parameter p::s_t P = '0) (output logic [2:0] y);
  assign y = P;
endmodule
module dut #(parameter p::s_t Q = p::S) (output logic [2:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    sub #(.P(Q)) u (.y(y));
  end
endmodule
