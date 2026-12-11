package pk; typedef struct packed { logic [3:0] tag; logic [3:0] data; } g_t; endpackage
interface ifc;
  import pk::*;
  g_t [1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb p.flit = '0;
endmodule
module top #(parameter bit EN = 1) (output logic [15:0] o);
  ifc f();
  assign o = f.flit;
  if (EN) begin : g
    sub u(.p(f));
  end
endmodule
