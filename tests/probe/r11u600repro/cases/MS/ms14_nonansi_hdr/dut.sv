interface bus(clk);
  input logic clk;
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  logic clk;
  bus i(clk);
  sub u(i);
endmodule
