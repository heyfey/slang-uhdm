interface sub;
  logic q;
endinterface

interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  modport mon(input d, input v, input clk);
endinterface


module D #(parameter int P) (ifc.mon m, sub n, output logic o2, output logic o);
  if (m.W > 2) begin : g
    assign o = m.v;
  end else begin : h
    assign o = 1'b0;
  end
  assign o2 = n.q;
endmodule

module top;
  ifc i ();
  sub sb ();
  logic o, o2;
  if (0) begin : g
    D #(.P(1)) u (.m(i), .o(o), .n(sb), .o2(o2));
  end
endmodule
