module dut #(parameter real Q = 0.25)(input logic i, input logic j, output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
