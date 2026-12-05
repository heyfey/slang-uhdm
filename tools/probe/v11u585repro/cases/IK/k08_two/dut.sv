interface bus;
  struct packed { logic [1:0] a; logic [5:0] b; } m; union packed { logic [7:0] a; logic [7:0] b; } n;
  modport mp(input m, input n);
endinterface
module ser(bus.mp p, output logic [7:0] o);
  assign o = p.m ^ p.n;
endmodule
module top(output logic [7:0] o);
  bus i();
  ser u(.p(i), .o(o));
endmodule
