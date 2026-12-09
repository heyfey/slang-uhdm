module dut(output logic o);
  localparam real Q = 0.25;
  wire w = Q ? 1'b1 : 1'b0;
  assign o = w;
endmodule
