module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + K;
endmodule
module dut #(parameter int Q = -5) (input logic signed [7:0] a, output logic signed [15:0] y0);
  sub #(.K(Q)) u0(.a(a), .y(y0));
endmodule
