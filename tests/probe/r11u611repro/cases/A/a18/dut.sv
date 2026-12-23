module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input d_t x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = {x, 1'b0};
  assign y = v;
endmodule
