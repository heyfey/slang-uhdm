interface bus(input logic ck);
  logic a, b;
  modport m(input .c(ck), input a, output b);
  modport s(input .c(ck), input b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
