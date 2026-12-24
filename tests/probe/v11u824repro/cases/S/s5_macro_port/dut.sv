interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

`define MPORT ifc.mon m
module D #(parameter int P) (`MPORT, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule
