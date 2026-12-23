module sub #(parameter signed K = 64'sh1_0000_0003) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
