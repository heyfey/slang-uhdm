interface bus;
  struct packed { logic [1:0] a; logic [1:0] b; } m [2];
  modport mp(input m);
endinterface
module ser(bus.mp p, output logic [7:0] o);
  assign o = {p.m[0], p.m[1]};
endmodule
module top(output logic [7:0] o);
  bus i();
  ser u(.p(i), .o(o));
endmodule
