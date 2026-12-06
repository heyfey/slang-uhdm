interface ifc;
  logic s;
  modport mp (input s);
endinterface
interface prg (interface i);
endinterface
module top;
  ifc u_i ();
  prg u_p (.i(u_i));
endmodule
