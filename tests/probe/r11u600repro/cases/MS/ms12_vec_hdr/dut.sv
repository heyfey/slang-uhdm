interface bus(input logic [3:0] clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  logic [3:0] clk;
  bus i(clk);
  sub u(i);
endmodule
