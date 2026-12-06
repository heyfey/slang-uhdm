interface bus(input bit ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  bit ck;
  bus i(ck);
  sub u(.p(i));
endmodule
