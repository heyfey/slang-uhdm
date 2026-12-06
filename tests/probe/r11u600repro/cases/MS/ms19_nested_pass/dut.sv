interface bus(input logic clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module leaf(bus p);
endmodule
module mid(bus q);
  leaf l(q);
endmodule
module top;
  logic clk;
  bus i(clk);
  mid u(i);
endmodule
