module sub #(parameter P = 1) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + P;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y);
  if (1) begin : g
    sub u1(.a(a), .y(y));
  end
  defparam g.u1.P = -6;
endmodule
