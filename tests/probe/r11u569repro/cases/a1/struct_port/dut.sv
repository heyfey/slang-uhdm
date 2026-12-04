module dut #(parameter int W = 8) (input logic [W:0] i, output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign x = i;
  assign o = x.a;
endmodule
