module sub #(parameter type T = logic [3:0], parameter type U = T) (input logic [31:0] a, output U y);
  assign y = U'(a);
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0, output logic [6:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [6:0])) u1(.a(a), .y(y1));
endmodule
