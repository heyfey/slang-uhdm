module dut(output logic o);
  localparam real Q = 1.0;
  assign o = !Q;
endmodule
