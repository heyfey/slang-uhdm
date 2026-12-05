module dut (output logic t);
  localparam real Q = 0.25;
  assign t = Q ? 1'b1 : 1'b0;
endmodule
