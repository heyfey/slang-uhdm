module dut(input logic i, input logic j, output logic o);
  assign o = 1.0 || i;
endmodule
