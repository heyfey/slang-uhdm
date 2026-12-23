module inner #(parameter int W = 4, parameter type T = logic [W-1:0]) (input logic [W-1:0] d, output logic [W-1:0] q);
  typedef struct packed { logic b; T a; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q, input logic [3:0] e, output logic [3:0] f);
  inner #(8) u_a (.d(d), .q(q));
  inner u_b (.d(e), .q(f));
endmodule
