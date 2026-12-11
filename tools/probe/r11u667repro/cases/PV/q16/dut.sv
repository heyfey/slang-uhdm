package pk; typedef struct packed { logic [3:0] tag; logic [3:0] data; } g_t; endpackage
interface ifc;
  import pk::*;
  g_t [1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb begin p.flit = 16'h0; p.flit[1].tag = 4'd3; p.flit[0] = '1; end
endmodule
module top(output logic [15:0] o);
  ifc f();
  assign o = f.flit;
  sub u(.p(f));
endmodule
