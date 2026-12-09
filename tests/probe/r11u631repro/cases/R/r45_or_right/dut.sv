module dut(output logic o);
  localparam real Q = 0.25;
  assign o = 1'b0 || Q;
endmodule
