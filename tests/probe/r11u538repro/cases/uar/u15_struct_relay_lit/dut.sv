typedef struct packed { logic a; logic b; logic c; } m_t;
module sub #(parameter m_t M = '{a: 1'b0, b: 1'b0, c: 1'b0}) (output logic [2:0] y);
  assign y = M;
endmodule
module dut #(parameter m_t M = '{a: 1'b1, b: 1'b0, c: 1'b1}) (output logic [2:0] y);
  sub #(.M(M)) u(.y(y));
endmodule
