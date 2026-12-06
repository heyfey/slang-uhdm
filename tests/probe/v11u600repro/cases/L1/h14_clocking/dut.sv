interface bus(input logic ck);
  logic a, b;
  clocking cb @(posedge ck);
    input a;
  endclocking
  modport m(clocking cb, input ck, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
