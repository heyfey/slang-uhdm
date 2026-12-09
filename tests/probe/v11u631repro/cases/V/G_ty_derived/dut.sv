module dut(input logic i, input logic j, output logic o);
  localparam real P = 0.125;
  localparam real Q = P * 2;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
