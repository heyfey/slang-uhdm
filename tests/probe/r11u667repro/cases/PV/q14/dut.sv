interface ifc #(parameter int CH = 2);
  typedef enum logic [1:0] {A, B} e_t;
  e_t [CH-1:0] flit;
  modport s(output flit);
endinterface
module sub(ifc.s p);
  always_comb p.flit = '0;
endmodule
module top(output logic [3:0] o);
  ifc f();
  assign o = f.flit;
  sub u(.p(f));
endmodule
