interface bus(input logic ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
interface outer(bus p);
endinterface
module top;
  logic ck;
  bus i(ck);
  outer o(.p(i));
endmodule
