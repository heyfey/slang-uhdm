interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  modport mon(input d, input v, input clk);
endinterface


module D #(parameter int P) (ifc.mon m, output logic o);
  assert property (@(posedge m.clk) m.v |-> m.v);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o, o2;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule
