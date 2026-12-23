interface bus(inout wire ck);
  logic a, b;
  modport m(inout ck, input a, output b);
  modport s(inout ck, input b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  wire ck;
  bus i(ck);
  sub u(.p(i));
endmodule
