module dut #(parameter real Q = 1.0000001 + 0.0)(input logic i, output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
