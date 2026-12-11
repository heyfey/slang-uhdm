interface ifc #(parameter int CH = 2);
  typedef struct packed { logic [3:0] tag; logic [3:0] data; } f_t;
  f_t [CH-1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb p.flit = '0;
endmodule
module top(output logic [47:0] o);
  ifc f[3]();
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k*16 +: 16] = f[k].flit;
    sub u(.p(f[k]));
  end
endmodule
