module dut(input logic i, input logic j, output logic o);
  localparam real Q = 1.0000001 * 1;
  assign o = !Q;
endmodule
