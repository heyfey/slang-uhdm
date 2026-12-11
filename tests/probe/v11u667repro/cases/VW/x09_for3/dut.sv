interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[0].v;
endmodule
module top(output logic [3:0] o);
  ifc a [2] ();
  logic [3:0] oo [3];
  for (genvar k = 0; k < 3; k++) begin : g
    sub u (.p(a), .o(oo[k]));
  end
  assign o = oo[0];
endmodule
