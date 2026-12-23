module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [0:W-1] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
