module sub #(parameter signed K = -2, parameter signed J = K * 3) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K + J;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0, y1);
  sub u0(.a(a), .y(y0));
  sub #(.K(5)) u1(.a(a), .y(y1));
endmodule
