module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef struct packed { T a; logic b; } m_t;
  m_t [1:0] r;
  assign r[0].a = d;
  assign r[0].b = 1'b0;
  assign r[1] = r[0];
  assign q = r[1].a;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
