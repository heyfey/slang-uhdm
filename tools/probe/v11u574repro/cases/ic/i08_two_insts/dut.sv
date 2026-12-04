interface A(input logic clk, input logic rst);
  logic [3:0] y;
  logic [1:0] s;
  modport m(input clk, rst, output y, s);
endinterface
interface B(input logic c, input logic r);
  logic [3:0] q;
endinterface
module mid(A.m lsu);
  B p1(lsu.clk, lsu.rst), p2(lsu.rst, lsu.clk);
endmodule
module dut(input logic clk, input logic rst);
  A a_i(.clk(clk), .rst(rst));
  mid u(.lsu(a_i.m));
endmodule
