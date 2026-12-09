module dut(input logic i, input logic j, output logic o);
  localparam real Q = 3.0;
  assign o = Q ? 1 : 0;
endmodule
