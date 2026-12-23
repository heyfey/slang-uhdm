module sub #(parameter P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut #(parameter N = -9) (input logic signed [7:0] a, output logic signed [39:0] y);
  sub u1(.a(a), .y(y));
  defparam u1.P = N;
endmodule
