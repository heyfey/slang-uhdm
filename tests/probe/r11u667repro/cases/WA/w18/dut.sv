interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p, output logic [3:0] o);
  assign o = p.v;
endmodule
module top(input logic [3:0] x, output logic [3:0] o);
  ifc a [2] ();
  assign a[1].v = x;
  if (1) begin : g
    sub u (.p(a[1]), .o(o));
  end
endmodule
