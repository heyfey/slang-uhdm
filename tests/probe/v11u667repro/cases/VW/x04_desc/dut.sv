interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [1:0], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(output logic [3:0] o);
  ifc a [1:0] ();
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
