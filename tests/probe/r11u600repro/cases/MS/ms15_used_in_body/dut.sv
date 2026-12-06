interface bus(input logic clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
  always @(posedge p.clk) p.gnt <= p.req;
endmodule
module top;
  logic clk;
  bus i(clk);
  sub u(i);
endmodule
