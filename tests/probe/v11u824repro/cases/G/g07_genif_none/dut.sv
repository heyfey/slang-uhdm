interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  modport mon(input d, input v, input clk);
endinterface


module D (ifc.mon m, output logic o);
  if (m.W > 2) begin : g
    assign o = m.v;
  end else begin : h
    assign o = 1'b0;
  end
endmodule

module top;
  ifc i ();
  logic o, o2;
  if (0) begin : g
    D u (.m(i), .o(o));
  end
endmodule
