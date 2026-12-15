package p;
  typedef logic [8-1:0] T;
endpackage
interface ifc;
  import p::*;
  T a;
  T b;
endinterface
module top;
  ifc i();
endmodule
