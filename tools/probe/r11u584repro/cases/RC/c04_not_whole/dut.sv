module dut (output logic t);
  localparam real Q = 1.0;
  assign t = !Q;
endmodule
