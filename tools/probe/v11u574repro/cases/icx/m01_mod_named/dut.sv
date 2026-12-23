interface A(input logic clk, input logic rst);
  logic [3:0] y;
  modport m(input clk, rst, output y);
endinterface
module S #(parameter int W = 1, parameter int X = 1, parameter int Y = 1)(input logic c, input logic r);
endmodule
module mid(A.m lsu);
  S #(.W(2)) port(lsu.clk, lsu.rst);
endmodule
module dut(input logic clk, input logic rst);
  A a_i(.clk(clk), .rst(rst));
  mid u(.lsu(a_i.m));
endmodule
