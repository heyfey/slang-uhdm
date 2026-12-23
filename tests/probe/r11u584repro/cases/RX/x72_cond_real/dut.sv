module dut (input logic i, output logic t1, t2);
  localparam real Q = 0.25, N = -0.0;
  assign t1 = Q ? 1'b1 : 1'b0;
  assign t2 = N ? 1'b1 : 1'b0;
endmodule
