interface bus(input logic ck);
  logic a, b;
  modport b_lo(input ck, a, output b);
  modport A_up(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
