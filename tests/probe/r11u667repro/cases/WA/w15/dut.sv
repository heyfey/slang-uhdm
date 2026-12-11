interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [1:0], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(input logic [3:0] x, output logic [11:0] o);
  ifc a [1:0] ();
  assign a[1].v = x;
  if (1) begin : g
    sub u (.p(a), .o(o[3:0]));
  end
endmodule
