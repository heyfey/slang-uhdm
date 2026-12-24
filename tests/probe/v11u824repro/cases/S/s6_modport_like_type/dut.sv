interface ifc;
  typedef logic t;
  logic v;
  logic clk;
  modport t2(input v, input clk);
  modport logic_t(input v);
endinterface

module D #(parameter int P) (ifc.logic_t m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule
