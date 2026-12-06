package pk;
  typedef struct packed { logic a; logic b; } st_t;
endpackage
interface bus(input pk::st_t clk);
  logic req, gnt;
  modport m(input clk, req, output gnt);
  modport s(input clk, gnt, output req);
endinterface
module sub(bus p);
endmodule
module top;
  pk::st_t clk;
  bus i(clk);
  sub u(i);
endmodule
