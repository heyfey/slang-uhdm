module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [2*W-1:0] x, output logic [2*W-1:0] y);
  typedef struct packed { d_t a; d_t b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
