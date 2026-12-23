package pk;
  typedef enum logic [1:0] {IDLE, RUN} st_e;
endpackage
interface bus(input pk::st_e ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  pk::st_e ck;
  bus i(ck);
  sub u(.p(i));
endmodule
