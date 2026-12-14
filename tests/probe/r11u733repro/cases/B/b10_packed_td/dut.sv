module dut (output logic [3:0] q);
  typedef logic [3:0] t_t;
  localparam t_t P = 4'd5;
  assign q = P;
endmodule
