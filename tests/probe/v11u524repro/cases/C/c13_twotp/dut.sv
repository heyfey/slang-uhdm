module inner #(parameter type T = logic [3:0], parameter type U = T) (input T d, output U q);
  typedef struct packed { T a; U b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = d;
  assign q = r.b;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
