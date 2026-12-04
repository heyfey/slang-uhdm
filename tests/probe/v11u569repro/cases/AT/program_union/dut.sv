program prg #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  typedef union packed { t_t a; logic [W-1:0] b; } u_t;
  u_t x;
endprogram
module dut (output logic [31:0] o);
  prg u();
  assign o = 0;
endmodule
