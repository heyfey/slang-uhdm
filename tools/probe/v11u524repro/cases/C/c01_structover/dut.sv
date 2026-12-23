typedef struct packed { logic [1:0] x; logic [2:0] y; } s_t;
module inner #(parameter type T = logic) (input T d, output T q);
  typedef struct packed { T a; logic b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input s_t d, output s_t q);
  inner #(.T(s_t)) u_in (.d(d), .q(q));
endmodule
