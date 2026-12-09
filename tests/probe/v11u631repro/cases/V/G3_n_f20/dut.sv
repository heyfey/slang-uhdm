module dut(input logic i, input logic j, output logic o);
  localparam real Q = 1 / 4.0;
  assign o = !Q;
endmodule
