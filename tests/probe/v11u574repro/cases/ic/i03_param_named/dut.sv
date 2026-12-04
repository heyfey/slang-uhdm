interface A(input logic clk, input logic rst);
  logic [3:0] y;
  logic [1:0] s;
  modport m(input clk, rst, output y, s);
endinterface
interface B #(parameter int W = 1)(input logic c, input logic r);
  logic [W-1:0] q;
endinterface
module mid(A.m lsu);
  B #(.W(2)) port(lsu.clk, lsu.rst);
endmodule
module dut(input logic clk, input logic rst);
  A a_i(.clk(clk), .rst(rst));
  mid u(.lsu(a_i.m));
endmodule
