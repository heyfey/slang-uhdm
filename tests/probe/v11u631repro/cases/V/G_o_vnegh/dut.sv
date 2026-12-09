module dut(input logic i, input logic j, output logic o);
  localparam real Q = -0.5;
  assign o = Q || i;
endmodule
