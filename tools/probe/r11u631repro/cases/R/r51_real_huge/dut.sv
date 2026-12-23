module dut(output logic o);
  localparam real Q = 1.0e30;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
