interface ifc;
  logic s;
  modport mp (input s);
endinterface
module prg (ifc.mp i, input logic [1:0] a);
endmodule
module top;
  ifc u_i();
  logic [1:0] z;
  prg u_p (.i(u_i.mp), .a(z));
endmodule
