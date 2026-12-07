module dut #(parameter int W = 32, parameter type d_t = int) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
