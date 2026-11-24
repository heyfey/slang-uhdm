module inner #(parameter int W = 4) (input logic [W-1:0] d, output logic [W-1:0] q);
  localparam type L = logic [W-1:0];
  typedef struct packed { L a; logic b; } m_t;
  m_t r;
  assign r.a = d;
  assign r.b = 1'b0;
  assign q = r.a;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(6) u_in (.d(d), .q(q));
endmodule
