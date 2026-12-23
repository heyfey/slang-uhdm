interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(input logic [3:0] x, output logic [7:0] o);
  ifc a [2] ();
  ifc b [2] ();
  assign a[1].v = x;
  assign b[1].v = ~x;
  if (1) begin : g
    sub u (.p(a), .o(o[3:0]));
    sub u2 (.p(b), .o(o[7:4]));
  end
endmodule
