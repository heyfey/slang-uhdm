module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [15:0] y1);
  sub #(.K(7)) u1(.a(a), .y(y1));
endmodule
