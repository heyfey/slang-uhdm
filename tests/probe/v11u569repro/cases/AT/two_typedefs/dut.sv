module dut #(parameter int W = 8, parameter int V = 3) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef logic [V:0] u_t;
  typedef struct packed { t_t a; u_t b; t_t c; } s_t;
  s_t x;
  assign o = x;
endmodule
