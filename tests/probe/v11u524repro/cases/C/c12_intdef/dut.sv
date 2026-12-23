module inner #(parameter type T = int) (input T d, output T q);
  typedef struct packed { T a; T c; } m_t;
  m_t r;
  assign r.a = d;
  assign r.c = d;
  assign q = r.c;
endmodule
module dut(input int unsigned d, output int unsigned q);
  inner #(.T(int unsigned)) u_in (.d(d), .q(q));
endmodule
