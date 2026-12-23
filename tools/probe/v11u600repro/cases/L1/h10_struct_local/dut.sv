interface bus(input logic [3:0] ck);
  typedef struct packed { logic x; logic y; } t_t;
  t_t a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p);
endmodule
module top;
  logic [3:0] ck;
  bus i(ck);
  sub u(.p(i));
endmodule
