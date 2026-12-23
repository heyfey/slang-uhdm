interface bus;
  logic clk;
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  bus i();
  sub u(i);
endmodule
