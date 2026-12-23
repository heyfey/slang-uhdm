interface bus(input logic ck [2]);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck [2];
  bus i(ck);
  sub u(.p(i));
endmodule
