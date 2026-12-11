interface ifc;
  logic v;
  modport m (input v);
endinterface
module ca(ifc i [2], output logic [1:0] y);
  assign y = {i[1].v, i[0].v};
endmodule
module mid(output logic [1:0] o);
  ifc u [2] ();
  if (1) begin : g
    ca a (.i(u), .y(o));
  end
endmodule
module up(output logic [1:0] o);
  mid m (.o(o));
endmodule
module top(output logic [1:0] o, output logic [1:0] p, output logic [1:0] q);
  mid m0 (.o(o));
  mid m1 (.o(p));
  up u0 (.o(q));
endmodule
