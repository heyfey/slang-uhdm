module dut(input logic i, input logic j, output logic o);
  localparam real Q = 2.5000001 + 0.0;
  assign o = Q || i;
endmodule
