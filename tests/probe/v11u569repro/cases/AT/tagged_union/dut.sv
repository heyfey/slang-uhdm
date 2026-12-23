module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef union tagged packed { t_t a; logic [W-1:0] b; } u_t;
  u_t x;
  assign o = x;
endmodule
