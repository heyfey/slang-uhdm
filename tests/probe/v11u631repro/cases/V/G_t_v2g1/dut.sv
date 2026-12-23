module dut(input logic i, input logic j, output logic o);
  localparam real Q = 2147483648.0;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
