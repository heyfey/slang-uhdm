interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(input logic [3:0] x, output logic [3:0] o);
  if (1) begin : g
    ifc a [2] ();
    assign a[1].v = x;
    sub u (.p(a), .o(o));
  end
endmodule
