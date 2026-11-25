module leaf #(parameter P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module sub (input logic signed [7:0] a, output logic signed [39:0] y);
  leaf v(.a(a), .y(y));
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  sub u(.a(a), .y(y));
  defparam u.v.P = -3;
endmodule
