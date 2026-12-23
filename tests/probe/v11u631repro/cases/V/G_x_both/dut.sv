module dut(input logic i, input logic j, output logic o);
  localparam real Q = 0.25;
  localparam real N = 0.0;
  assign o = Q && N;
endmodule
