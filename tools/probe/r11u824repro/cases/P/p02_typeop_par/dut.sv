interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int P = 1) (ifc.mon m, output logic o);
  if (type(m.v) == type(logic)) begin : g
    assign o = m.v;
  end
endmodule

module top;
  ifc i ();
  logic o;
  arb a (.m(i), .o(o));
endmodule
