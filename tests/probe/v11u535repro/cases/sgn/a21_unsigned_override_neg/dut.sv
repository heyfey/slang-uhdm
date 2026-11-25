module sub #(parameter unsigned K = 3) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0, y1);
  sub #(.K(-1)) u0(.a(a), .y(y0));
  sub #(.K(1-4)) u1(.a(a), .y(y1));
endmodule
