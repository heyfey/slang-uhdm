module sub #(parameter signed [7:0] K = -2) (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [15:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
