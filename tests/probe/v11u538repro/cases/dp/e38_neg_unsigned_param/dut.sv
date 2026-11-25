module sub #(parameter int P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  localparam logic [3:0] X = 4'd4;
  sub u1(.a(a), .y(y));
  defparam u1.P = -X;
endmodule
