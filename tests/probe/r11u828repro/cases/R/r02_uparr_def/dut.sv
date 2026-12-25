interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int P [1:0] = '{1, 2}) (ifc.mon m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    arb #(.P('{1, 2})) u (.m(i), .o(o));
  end
endmodule
