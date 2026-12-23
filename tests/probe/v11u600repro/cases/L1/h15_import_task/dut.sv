interface bus(input logic ck);
  logic a, b;
  task automatic tk(); endtask
  modport m(input ck, a, output b, import tk);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic ck;
  bus i(ck);
  sub u(.p(i));
endmodule
