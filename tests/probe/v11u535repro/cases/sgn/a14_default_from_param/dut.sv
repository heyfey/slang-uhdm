module sub #(parameter int W = 4, parameter signed K = W - 10) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0, y1);
  sub u0(.a(a), .y(y0));
  sub #(.W(20)) u1(.a(a), .y(y1));
endmodule
