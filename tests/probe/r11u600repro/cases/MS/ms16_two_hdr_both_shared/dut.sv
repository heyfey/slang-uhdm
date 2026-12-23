interface bus(input logic clk, input logic rst);
  logic req, gnt;
  modport m(input clk, rst, req, output gnt);
  modport s(input rst, clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  logic clk, rst;
  bus i(clk, rst);
  sub u(i);
endmodule
