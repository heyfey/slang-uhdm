interface bus(input logic clk);
  logic req, gnt;
  modport s(input clk, gnt, output req);
  modport m(input clk, req, output gnt);
endinterface
module sub(bus p);
endmodule
module top;
  logic clk;
  bus i(clk);
  sub u(i);
endmodule
