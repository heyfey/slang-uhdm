module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef struct { T a [2]; logic b; } m_t;
  m_t r;
  assign r.a[0] = d;
  assign r.a[1] = d;
  assign q = r.a[1];
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
