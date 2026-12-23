module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [2*W-1:W] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
