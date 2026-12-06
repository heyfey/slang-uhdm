interface ifc;
  logic s;
endinterface
program prg (interface a, interface b);
endprogram
module top;
  ifc u1 ();
  ifc u2 ();
  prg u_p (.a(u1), .b(u2));
endmodule
