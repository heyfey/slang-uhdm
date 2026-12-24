interface ifc;
  parameter int W = 4;
  logic [W-1:0] v;
  modport mon(input v);
endinterface

module arb #(parameter int P = 8) (ifc.mon m, output logic [m.W-1:0] o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic [3:0] o;
  if (0) begin : g
    arb #(.P(1)) u (.m(i), .o(o));
  end
endmodule
