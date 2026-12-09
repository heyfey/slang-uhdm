module dut(input logic i, output logic o, output logic o2);
  localparam real Q = 0.25;
  assign o = !Q;
  assign o2 = Q ? i : 1'b0;
endmodule
