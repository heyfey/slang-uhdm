module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [39:0] y0, y1, y2);
  sub #(.K(32'hFFFF_FFFF)) u0(.a(a), .y(y0));
  sub #(.K(8'sh80)) u1(.a(a), .y(y1));
  sub #(.K(100)) u2(.a(a), .y(y2));
endmodule
