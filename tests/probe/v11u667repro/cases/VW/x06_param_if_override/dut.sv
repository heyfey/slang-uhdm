interface ifc #(parameter W = 4); logic [W-1:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[0].v;
endmodule
module top(output logic [3:0] o);
  ifc #(.W(4)) a [2] ();
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
