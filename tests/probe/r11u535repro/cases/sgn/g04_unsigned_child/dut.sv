module sub #(parameter unsigned K = 5) (input logic [7:0] a, output logic [15:0] y);
  assign y = a + K;
endmodule
module dut(input logic [7:0] a, output logic [15:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
