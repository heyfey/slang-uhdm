module dut(input logic i, input logic j, output logic o);
  localparam real Q = 3.0/2;
  assign o = Q || i;
endmodule
