interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc p [2], output logic [3:0] o);
  assign o = p[0].v;
endmodule
module top(output logic [3:0] o);
  ifc a [2] ();
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
