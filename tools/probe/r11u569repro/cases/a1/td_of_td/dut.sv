module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef t_t t2_t;
  typedef struct packed { t2_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
