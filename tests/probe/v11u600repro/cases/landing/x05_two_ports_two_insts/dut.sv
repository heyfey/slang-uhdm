interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module sub2(bus.m a, bus.s b);
  assign a.d = '0;
endmodule
module top(input logic clk);
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  sub2 u(.a(i1), .b(i2));
endmodule
