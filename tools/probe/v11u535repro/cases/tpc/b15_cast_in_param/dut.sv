module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output logic [31:0] y);
  localparam T X = T'(37);
  assign y = a + X;
endmodule
module dut(input logic [31:0] a, output logic [31:0] y0, y1);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [7:0])) u1(.a(a), .y(y1));
endmodule
