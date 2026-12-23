module sub #(parameter int P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0, y1);
  sub u1(.a(a), .y(y0));
  sub u2(.a(a), .y(y1));
  defparam u1.P = -1, u2.P = -2;
endmodule
