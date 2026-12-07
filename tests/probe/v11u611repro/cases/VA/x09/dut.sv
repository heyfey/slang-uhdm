module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type e_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
  e_t q;
  assign q = x[W:1];
endmodule
