interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int P = 8) (ifc.mon m, output logic o);
  assign o = m.v;
endmodule

module top;
endmodule
