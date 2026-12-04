interface A(input logic clk, input logic rst);
  logic [3:0] y;
  modport m(input clk, rst, output y);
endinterface
interface B(input logic clk, input logic rst);
  logic [3:0] q;
endinterface
module sub(input logic clk, input logic rst);
endmodule
module mid(A.m lsu);
  B port(.clk(lsu.clk), .rst(lsu.rst));
endmodule
module dut(input logic clk, input logic rst);
  A a_i(.clk(clk), .rst(rst));
  mid u(.lsu(a_i.m));
endmodule
