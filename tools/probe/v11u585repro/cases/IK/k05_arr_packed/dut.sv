interface bus;
  struct packed { logic [1:0] a; logic [1:0] b; } [1:0] m;
  modport mp(input m);
endinterface
module ser(bus.mp p, output logic [7:0] o);
  assign o = p.m;
endmodule
module top(output logic [7:0] o);
  bus i();
  ser u(.p(i), .o(o));
endmodule
