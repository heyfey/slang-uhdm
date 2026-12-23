module dut(output logic o);
  localparam real Q = 0.25;
  assign o = Q > 0.1;
endmodule
