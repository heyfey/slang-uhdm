package pk; typedef logic [3:0] T; endpackage
interface ifc; import pk::*; T v; modport m(input v); endinterface
module sub #(parameter int N = 2) (ifc.m p [N], output logic [3:0] o);
  assign o = p[N-1].v;
endmodule
module top(input logic [3:0] x, output logic [3:0] o);
  ifc a [2] ();
  assign a[1].v = 'h5;
  if (1) begin : g
    sub #(.N(2)) u (.p(a), .o(o));
  end
endmodule
