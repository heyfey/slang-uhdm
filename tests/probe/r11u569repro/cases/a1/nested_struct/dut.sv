module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  typedef struct packed { s_t s; t_t c; } r_t;
  r_t x;
  assign o = x;
endmodule
