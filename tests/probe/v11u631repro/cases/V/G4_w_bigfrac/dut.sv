module dut(input logic i, input logic j, output logic o);
  localparam real Q = 1e15 + 0.25;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
