module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { union packed { d_t a; logic [W-1:0] c; } u; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
