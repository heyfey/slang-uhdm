// v848 grid Q: an interface signal \\x  read through an interface port
interface ifc;
  logic \\x ;
endinterface
module sub(ifc p, output logic o);
  assign o = p.\\x ;
endmodule
module top(input logic i, output logic o);
  ifc bus ();
  assign bus.\\x = i;
  sub s (.p(bus), .o(o));
endmodule
