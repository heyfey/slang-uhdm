interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module mid(bus.m p);
  leaf l(.p(p));
endmodule
module leaf(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus #(.W(6)) i(.clk(clk));
  mid u(.p(i));
endmodule
