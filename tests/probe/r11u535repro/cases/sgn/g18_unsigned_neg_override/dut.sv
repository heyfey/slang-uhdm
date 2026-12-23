module sub #(parameter unsigned K = 5) (input logic [7:0] a, output logic [31:0] y);
  assign y = a + K;
endmodule
module dut(input logic [7:0] a, output logic [31:0] y0);
  sub #(.K(-3)) u0(.a(a), .y(y0));
endmodule
