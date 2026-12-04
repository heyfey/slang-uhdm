module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  union packed { t_t a; logic [W-1:0] b; } x;
  assign o = x;
endmodule
