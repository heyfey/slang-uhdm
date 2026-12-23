module dut(output logic o);
  localparam real Q = 3.0e9;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
