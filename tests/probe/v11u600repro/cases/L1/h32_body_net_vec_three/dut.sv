interface bus(input logic ck);
  logic a, b;
  wire [3:0] w;
  modport m(input w, a, output b);
  modport n(input a);
  modport s(input w, b, output a);
  modport t(input w);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
