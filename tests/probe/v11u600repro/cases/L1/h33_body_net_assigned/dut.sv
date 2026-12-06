interface bus(input logic ck);
  logic a, b;
  wire w;
  assign w = a & ck;
  modport m(input w, a, output b);
  modport s(input w, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
