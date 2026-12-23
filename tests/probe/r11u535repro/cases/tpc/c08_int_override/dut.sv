module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [31:0] y);
  assign y = 32'(T'(a));
endmodule
module dut(input logic [31:0] a, output logic [31:0] y0, y1);
  sub #(.T(int)) u0(.a(a), .y(y0));
  sub #(.T(shortint)) u1(.a(a), .y(y1));
endmodule
