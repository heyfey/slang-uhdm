module dut(output logic o);
  localparam real Q = 0.25;
  localparam int P = Q ? 1 : 0;
  assign o = P;
endmodule
