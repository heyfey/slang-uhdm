module leaf #(parameter int L = 1) (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + L;
endmodule
module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [15:0] y);
  leaf #(.L(K)) l(.a(a), .y(y));
endmodule
module dut(input logic signed [7:0] a, output logic signed [15:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
