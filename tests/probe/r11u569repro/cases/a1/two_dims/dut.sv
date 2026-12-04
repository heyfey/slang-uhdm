module dut #(parameter int W = 8, parameter int H = 2) (output logic [31:0] o);
  typedef logic [H-1:0][W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
