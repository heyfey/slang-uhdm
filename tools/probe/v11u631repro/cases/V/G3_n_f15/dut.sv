module dut(input logic i, input logic j, output logic o);
  localparam real Q = 0.0000001 + 0.0;
  assign o = !Q;
endmodule
