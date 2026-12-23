interface bus(input logic clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  logic clk;
  bus i(clk);
  sub u1(i);
  sub u2(i);
endmodule
