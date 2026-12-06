interface bus(input logic ck);
  logic a, b;
  modport zz(input ck, a, output b);
  modport aa(input b, output a);
  modport mm(input ck, b, output a);
  modport bb(input ck, a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
