module inner #(parameter int W = 4, parameter type T = logic [W-1:0]) (input logic [W-1:0] d, output logic [W-1:0] q);
  typedef struct packed { T a; logic b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  inner #(.W(8)) u_in (.d(d), .q(q));
endmodule
