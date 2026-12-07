module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y, output logic [W-1:0] z);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  d_t q;
  assign v = x;
  assign y = v;
  assign z = q;
endmodule
