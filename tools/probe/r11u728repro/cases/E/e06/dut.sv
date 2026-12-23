module dut (output logic [15:0] o);
  typedef logic [7:0] b_t;
  typedef b_t al_t;
  localparam al_t [1:0] M = '{8'h12, 8'h34};
  assign o = M;
endmodule
