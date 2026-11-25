package p;
  typedef struct packed { logic a; logic b; logic c; } m_t;
  parameter m_t MRst = '{a: 1'b0, b: 1'b1, c: 1'b0};
endpackage
module sub #(parameter p::m_t M = p::MRst) (output logic [2:0] y);
  assign y = M;
endmodule
module dut #(parameter p::m_t M = p::MRst) (output logic [2:0] y);
  sub #(.M(M)) u(.y(y));
endmodule
