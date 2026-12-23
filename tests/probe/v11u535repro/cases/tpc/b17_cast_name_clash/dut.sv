module sub #(parameter type T = logic [3:0], parameter type W = logic [1:0]) (input logic [31:0] a, output logic [5:0] y);
  assign y = {W'(a), T'(a)};
endmodule
module dut(input logic [31:0] a, output logic [5:0] y0, output logic [9:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.W(logic [5:0])) u1(.a(a), .y(y1[5:0]));
  assign y1[9:6] = '0;
endmodule
