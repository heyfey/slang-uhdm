interface bus(input logic ck = 1'b0);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  bus i();
  sub u(.p(i));
endmodule
