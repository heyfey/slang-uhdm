interface ifc #(parameter int CH = 2);
  typedef struct packed { logic [3:0] tag; logic [3:0] data; } f_t;
  f_t [CH-1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb p.flit = '0;
endmodule
module top(output logic [15:0] o, output logic [15:0] o2);
  ifc f();
  ifc g();
  assign o = f.flit;
  assign o2 = g.flit;
  sub u(.p(f));
  sub u2(.p(g));
endmodule
