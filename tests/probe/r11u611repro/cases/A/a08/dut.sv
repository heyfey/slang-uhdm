module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y, output logic [W:0] z);
  typedef struct packed { d_t a; logic b; } s_t;
  typedef struct packed { logic c; d_t e; } r_t;
  s_t v;
  r_t u;
  assign v = x;
  assign u = x;
  assign y = v;
  assign z = u;
endmodule
