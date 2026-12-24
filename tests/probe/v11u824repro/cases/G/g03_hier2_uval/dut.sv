interface sub;
  logic q;
endinterface

interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  sub s ();
  modport mon(input d, input v, input clk);
endinterface


module D #(parameter int P) (ifc m, output logic o);
  assign o = m.s.q;
endmodule

module top;
  ifc i ();
  logic o, o2;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o));
  end
endmodule
