package pk; typedef struct packed { logic [3:0] tag; logic [3:0] data; } g_t; endpackage

interface ifc #(parameter int CH = 2);
  import pk::*;
  typedef struct packed { logic [3:0] tag; logic [3:0] data; } f_t;
  g_t [1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb p.flit = '0;
endmodule
module top(output logic [15:0] o);
  ifc f();
  assign o = f.flit;
  sub u(.p(f.s));
endmodule
