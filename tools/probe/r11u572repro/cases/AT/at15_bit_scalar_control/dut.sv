// control (residue): a scalar `bit` target is not this law's (golden keeps 2'b11 size 2)
module dut (output logic o);
  parameter bit P = 2'b11;
  assign o = 1'b0;
endmodule
