interface bus(input logic ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(interface.m p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
