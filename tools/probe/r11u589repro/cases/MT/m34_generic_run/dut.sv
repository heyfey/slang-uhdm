interface ifc;
  logic s;
endinterface
module prg (interface a, interface b);
endmodule
module top;
  ifc u1 ();
  ifc u2 ();
  prg u_p (.a(u1), .b(u2));
endmodule
