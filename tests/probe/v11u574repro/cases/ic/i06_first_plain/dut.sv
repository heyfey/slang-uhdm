interface A(input logic clk, input logic rst);
  logic [3:0] y;
  logic [1:0] s;
  modport m(input clk, rst, output y, s);
endinterface
interface B(input logic c, input logic r);
  logic [3:0] q;
endinterface
module mid(input logic x, A.m lsu);
  B port(x, lsu.rst);
endmodule
module dut(input logic clk, input logic rst);
  A a_i(.clk(clk), .rst(rst));
  mid u(.x(clk), .lsu(a_i.m));
endmodule
