interface bus(input logic clk);
  logic req, gnt;
  modport m(input req, output gnt);
  modport s(input clk, gnt, output req);
  modport t(input clk, gnt, req);
endinterface
module sub(bus p);
endmodule
module top;
  logic clk;
  bus i(clk);
  sub u(i);
endmodule
