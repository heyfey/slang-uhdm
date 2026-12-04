module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct { t_t a [2]; logic b; } s_t;
  s_t x;
  assign o = x.a[0];
endmodule
