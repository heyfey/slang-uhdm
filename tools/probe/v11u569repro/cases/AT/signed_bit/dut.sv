module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef bit signed [W-1:0] t_t;
  typedef struct packed { t_t a; t_t b; } s_t;
  s_t x;
  assign o = x;
endmodule
