interface bus #(parameter int W = 4)(input logic clk, input logic rst);
  logic [W-1:0] d;
  wire w;
  modport m(input clk, rst, w, output d);
  modport s(input clk, rst, w, d);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  logic rst;
  bus i(.clk(clk), .rst(rst));
  subm u(.p(i));
endmodule
