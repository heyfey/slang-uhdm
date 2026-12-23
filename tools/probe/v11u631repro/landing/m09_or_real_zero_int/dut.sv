module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [0:0] o);
  localparam real Q = 0.0; localparam int K = 0;
  assign o = Q || K;
endmodule
