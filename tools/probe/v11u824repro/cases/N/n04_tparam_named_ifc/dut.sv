interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module D #(parameter type ifc) (ifc m, output logic o);
  assign o = m[0];
endmodule

module top;
  logic [3:0] w;
  logic o;
  if (0) begin : g
    D #(.ifc(logic [3:0])) u (.m(w), .o(o));
  end
endmodule
