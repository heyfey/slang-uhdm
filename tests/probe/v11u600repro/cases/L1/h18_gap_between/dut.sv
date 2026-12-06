interface bus(input logic ck);
  logic a, b;
  modport m1(input ck, a);
  modport m2(input a, output b);
  modport m3(input ck, b);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
