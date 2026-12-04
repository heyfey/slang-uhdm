// control: x / z digits abstain
module dut (output logic o);
  parameter byte P = 4'b1x01;
  assign o = 1'b0;
endmodule
