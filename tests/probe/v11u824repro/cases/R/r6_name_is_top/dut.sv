interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module i #(parameter int P) (ifc.mon m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o, y;
  assign y = i.v;
  if (0) begin : g
    i #(.P(1)) u (.m(i), .o(o));
  end
endmodule

module top2;
  logic z;
  assign z = top.i.v;
endmodule
