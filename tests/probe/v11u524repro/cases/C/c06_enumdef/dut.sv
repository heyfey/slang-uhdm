typedef enum logic [1:0] {IDLE, RUN, DONE} st_t;
module inner #(parameter type T = st_t) (input T d, output T q);
  typedef struct packed { T s; logic v; } m_t;
  m_t r;
  assign r.s = d;
  assign r.v = 1'b1;
  assign q = r.s;
endmodule
module dut(input st_t d, output st_t q);
  inner u_in (.d(d), .q(q));
endmodule
