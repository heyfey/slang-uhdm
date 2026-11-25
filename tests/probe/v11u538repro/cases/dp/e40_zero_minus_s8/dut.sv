module sub #(parameter logic signed [7:0] P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  sub u1(.a(a), .y(y));
  defparam u1.P = 0 - 5;
endmodule
