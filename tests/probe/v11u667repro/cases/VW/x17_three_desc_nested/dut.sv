interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2:0], output logic [3:0] o);
  assign o = p[2].v;
endmodule
module top(output logic [3:0] o);
  ifc a [2:0] ();
  if (1) begin : g
    if (1) begin : h
      sub u (.p(a), .o(o));
    end
  end
endmodule
