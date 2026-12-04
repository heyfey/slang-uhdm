// control: a signed literal abstains
module dut (output logic o);
  parameter byte P = 2'sb11;
  assign o = 1'b0;
endmodule
