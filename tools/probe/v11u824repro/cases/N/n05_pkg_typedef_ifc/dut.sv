package p;
  typedef logic [3:0] ifc;
endpackage

interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module D import p::*; #(parameter int P) (ifc m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule
