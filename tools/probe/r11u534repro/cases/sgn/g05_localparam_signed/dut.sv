module sub (input logic signed [7:0] a, output logic signed [15:0] y);
  localparam signed K = -2;
  assign y = a + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [15:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
