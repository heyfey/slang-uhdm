module dut #(parameter W = 4) (output logic [W-1:0] y);
  typedef logic [W/2-1:0] be_t;
  be_t [1:0] be;
  assign be = '1;
  assign y = be;
endmodule
