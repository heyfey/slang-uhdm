module dut(input logic i, input logic j, output logic o);
  localparam real Q = 1.0;
  assign o = Q || i;
endmodule
