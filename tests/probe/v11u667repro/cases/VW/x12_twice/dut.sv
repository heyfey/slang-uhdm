interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[0].v;
endmodule
module mid(output logic [3:0] o);
  ifc a [2] ();
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
module top(output logic [3:0] o, output logic [3:0] q); mid m0(.o(o)); mid m1(.o(q)); endmodule
