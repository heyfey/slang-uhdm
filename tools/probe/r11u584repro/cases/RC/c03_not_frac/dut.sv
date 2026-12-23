module dut (output logic t);
  localparam real Q = 0.25;
  assign t = !Q;
endmodule
