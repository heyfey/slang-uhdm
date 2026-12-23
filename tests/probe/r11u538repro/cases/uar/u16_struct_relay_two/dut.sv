package p;
  typedef struct packed { logic a; logic b; logic c; } m_t;
  parameter m_t MRst = '{a: 1'b1, b: 1'b0, c: 1'b1};
endpackage
module leaf #(parameter p::m_t M = p::MRst) (output logic [2:0] y);
  assign y = M;
endmodule
module mid #(parameter p::m_t M = p::MRst) (output logic [2:0] y);
  leaf #(.M(M)) l(.y(y));
endmodule
module dut #(parameter p::m_t M = p::MRst) (output logic [2:0] y);
  mid #(.M(M)) m(.y(y));
endmodule
