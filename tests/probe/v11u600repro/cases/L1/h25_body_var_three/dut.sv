interface bus(input logic ck);
  logic a, b, c;
  modport m(input c, a, output b);
  modport s(input c, b, output a);
  modport t(input c, ck);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
