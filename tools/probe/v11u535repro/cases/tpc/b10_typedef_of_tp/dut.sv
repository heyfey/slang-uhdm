module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output logic [3:0] y);
  typedef T t2;
  assign y = t2'(a);
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
