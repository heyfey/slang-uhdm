module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef union packed { logic [W-1:0] a; logic [W-1:0] b; } u_t;
  u_t x;
  assign o = x;
endmodule
