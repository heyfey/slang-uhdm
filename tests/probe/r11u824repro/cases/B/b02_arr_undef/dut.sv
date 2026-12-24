interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int P) (ifc.mon m [1:0], output logic o);
  assign o = m[0].v;
endmodule

module top;
  ifc i [1:0] ();
  logic o;
  if (0) begin : g
    arb #(.P(1)) u (.m(i), .o(o));
  end
endmodule
