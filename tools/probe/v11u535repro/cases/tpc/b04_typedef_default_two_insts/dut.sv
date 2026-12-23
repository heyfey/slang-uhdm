typedef logic [5:0] w6_t;
module sub #(parameter type T = w6_t) (input logic [31:0] a, output T y);
  always_comb y = T'(a + 1);
endmodule
module dut(input logic [31:0] a, output logic [5:0] y0, output logic [11:0] y1, output int y2);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [11:0])) u1(.a(a), .y(y1));
  sub #(.T(int)) u2(.a(a), .y(y2));
endmodule
