module sub #(parameter P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  sub #(.P(2)) u1(.a(a), .y(y));
  defparam u1.P = -4;
endmodule
