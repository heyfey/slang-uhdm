module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  sub u1(.a(a), .y(y));
  defparam u1.K = 2 - 6;
endmodule
