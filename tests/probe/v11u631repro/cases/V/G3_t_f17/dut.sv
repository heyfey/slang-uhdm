module dut(input logic i, input logic j, output logic o);
  localparam real Q = 3.0e9 + 0.0000001;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
