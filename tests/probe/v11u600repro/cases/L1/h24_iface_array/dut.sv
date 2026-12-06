interface bus(input logic ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i[2](ck);
  sub u(.p(i[1]));
endmodule
