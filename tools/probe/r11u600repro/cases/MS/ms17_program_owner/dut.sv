interface bus(input logic clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
program pg(bus p);
endprogram
module top;
  logic clk;
  bus i(clk);
  pg u(i);
endmodule
