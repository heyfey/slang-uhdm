module dut #(parameter int W = 4, parameter type d_t = logic [3:0]) (input logic [4:0] x, output logic [4:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
