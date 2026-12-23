module dut(output real o);
  localparam real Q = 0.25;
  assign o = Q ? 1.5 : 2.5;
endmodule
