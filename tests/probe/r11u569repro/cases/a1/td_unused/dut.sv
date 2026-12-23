module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  assign o = W;
endmodule
