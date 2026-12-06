interface ifc;
  logic s;
  modport mp (input s);
endinterface
module prg (ifc i [2]);
endmodule
module top;
  ifc u_i [2] ();
  prg u_p (.i(u_i));
endmodule
