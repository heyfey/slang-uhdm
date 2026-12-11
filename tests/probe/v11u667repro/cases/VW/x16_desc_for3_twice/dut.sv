interface ifc; logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [1:0], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module mid(output logic [3:0] o);
  ifc a [1:0] ();
  logic [3:0] oo [3];
  for (genvar k = 0; k < 3; k++) begin : g
    sub u (.p(a), .o(oo[k]));
  end
  assign o = oo[0];
endmodule
module top(output logic [3:0] o, output logic [3:0] q); mid m0(.o(o)); mid m1(.o(q)); endmodule
