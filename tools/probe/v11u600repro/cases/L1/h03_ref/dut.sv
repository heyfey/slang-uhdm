interface bus(ref logic ck);
  logic a, b;
  modport m(ref ck, input a, output b);
  modport s(ref ck, input b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
