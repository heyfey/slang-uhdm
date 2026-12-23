interface ifc;
  logic s;
  modport mp (input s);
endinterface
module prg (ifc.mp i);
endmodule
module top;
  ifc u_i ();
  prg u_p (.i(u_i));
endmodule
