interface bus(input logic ck);
  logic a, b;
  wire w;
  modport m(input ck, w, a, output b);
  modport s(input w, ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
