module dut(output logic o1, o2);
  localparam real Q = 0.25;
  assign o1 = Q ? 1'b1 : 1'b0;
  assign o2 = !Q;
endmodule
