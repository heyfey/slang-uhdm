interface ifc; logic [3:0] v; modport m(input v); endinterface
module leaf(ifc.m p [2], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module mid(ifc.m p [2], output logic [3:0] o);
  leaf l (.p(p), .o(o));
endmodule
module top(input logic [3:0] x, output logic [3:0] o);
  ifc a [2] ();
  assign a[1].v = x;
  if (1) begin : g
    mid u (.p(a), .o(o));
  end
endmodule
