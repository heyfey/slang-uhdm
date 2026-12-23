interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
interface bus2(input logic clk);
  logic e;
  modport m(input clk, output e);
  modport s(input clk, input e);
endinterface
module sub2(bus.m a, bus2.m b);
  assign a.d = '0;
  assign b.e = 1'b0;
endmodule
module top(input logic clk);
  bus i(.clk(clk));
  bus2 j(.clk(clk));
  sub2 u(.a(i), .b(j));
endmodule
