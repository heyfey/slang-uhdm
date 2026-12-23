module sub #(parameter signed K = 'hFFFF_FFFF) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
