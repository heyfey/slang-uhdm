interface bus(input logic ck);
  logic a, b;
  modport m(input ck, a, output b);
  modport s(input ck, b, output a);
endinterface
module sub(bus p, output logic q);
  always_ff @(posedge p.ck) q <= p.a;
endmodule
module top;
  logic ck, q;
  bus i(ck);
  sub u(.p(i), .q(q));
endmodule
