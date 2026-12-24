interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module D #(parameter int P) (ifc.mon m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule

module top2;
  logic y;
  assign y = top.i.v;
endmodule
