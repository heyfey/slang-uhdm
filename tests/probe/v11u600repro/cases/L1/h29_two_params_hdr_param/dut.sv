interface bus #(parameter W = 2) (input logic [W-1:0] ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic [1:0] ck;
  bus i(ck);
  sub u(.p(i));
endmodule
