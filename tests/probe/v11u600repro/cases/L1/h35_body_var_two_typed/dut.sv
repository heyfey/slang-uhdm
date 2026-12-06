interface bus(input logic ck);
  logic a, b;
  logic [3:0] v;
  modport m(input v, a, output b);
  modport s(input v, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
