module dut (output logic [3:0] y);
  typedef logic [3:0] nib_t;
  localparam nib_t [1:0] PKD = '{4'd9, 4'd10};
  assign y = PKD[0];
endmodule
