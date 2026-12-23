module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0);
  sub #(.K(64'sh2_0000_0001)) u0(.a(a), .y(y0));
endmodule
