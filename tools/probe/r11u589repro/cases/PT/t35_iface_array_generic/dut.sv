interface ifc;
  logic s;
  modport mp (input s);
endinterface
program prg (interface i [2]);
endprogram
module top;
  ifc u_i [2] ();
  prg u_p (.i(u_i));
endmodule
