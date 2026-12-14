module dut (output logic [7:0] q);
  typedef logic [1:0][3:0] t_t;
  localparam t_t P = 8'd5;
  assign q = P;
endmodule
