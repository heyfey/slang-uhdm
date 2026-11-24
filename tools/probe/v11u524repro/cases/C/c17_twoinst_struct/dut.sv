typedef struct packed { logic [2:0] x; logic y; } s_t;
module inner #(parameter type T = logic [1:0]) (input T d, output T q);
  typedef struct packed { logic b; T a; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input s_t d, output s_t q, input logic [1:0] e, output logic [1:0] f);
  inner #(s_t) u_a (.d(d), .q(q));
  inner u_b (.d(e), .q(f));
endmodule
