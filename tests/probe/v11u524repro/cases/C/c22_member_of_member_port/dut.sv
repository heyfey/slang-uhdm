module leaf #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  typedef struct packed { T a; logic [1:0] b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = '0;
  leaf #(.T(T)) u_leaf (.d(r.a), .q(q));
endmodule
module dut(input logic [9:0] d, output logic [9:0] q);
  inner #(logic [9:0]) u_in (.d(d), .q(q));
endmodule
