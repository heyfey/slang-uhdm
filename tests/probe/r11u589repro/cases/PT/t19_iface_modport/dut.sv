interface ifc;
  logic s;
  modport mp (input s);
endinterface
program prg (ifc.mp i);
endprogram
module top;
  ifc u_i ();
  prg u_p (.i(u_i));
endmodule
