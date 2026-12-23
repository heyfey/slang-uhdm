interface bus;
  struct packed { struct packed { logic [1:0] c; } a; logic [5:0] b; } m;
  modport mp(input m);
endinterface
module ser(bus.mp p, output logic [7:0] o);
  assign o = p.m;
endmodule
module top(output logic [7:0] o);
  bus i();
  ser u(.p(i), .o(o));
endmodule
