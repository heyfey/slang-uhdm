interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(input logic [3:0] x, output logic [11:0] o);
  ifc a [2] ();
  assign a[1].v = x;
  for (genvar k = 0; k < 3; k++) begin : g
    sub u (.p(a), .o(o[k*4 +: 4]));
  end
endmodule
