module dut (output logic [15:0] o);
  typedef logic [7:0] b_t;
  localparam b_t [1:0] M = '{8'h12, 8'h34};
  assign o = M;
endmodule
