module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef struct packed { T a; logic b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input logic [4:0] d, output logic [4:0] q);
  inner #(struct packed { logic [1:0] x; logic [2:0] y; }) u_in (.d(d), .q(q));
endmodule
