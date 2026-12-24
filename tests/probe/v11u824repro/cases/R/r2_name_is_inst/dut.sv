interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module leaf (output logic o);
  assign o = 1'b1;
endmodule

module u #(parameter int P) (ifc.mon m, output logic o);
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o, y;
  leaf u (.o(y));
  assign o = u.o;
  if (0) begin : g
    u #(.P(1)) k (.m(i), .o());
  end
endmodule
