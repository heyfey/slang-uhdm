package p;
  typedef logic [6:0] w_t;
endpackage
module inner #(parameter type T = p::w_t) (input T d, output T q);
  typedef struct packed { T a; logic b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input logic [6:0] d, output logic [6:0] q);
  inner u_in (.d(d), .q(q));
endmodule
