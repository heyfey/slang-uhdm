package p;
  typedef logic [3:0] d_t;
endpackage
interface ifc;
  typedef logic [7:0] d_t;
  d_t a;
endinterface
module top;
  import p::*;
  d_t x;
  ifc i();
  assign x = 4'h1; assign i.a = 8'h2;
endmodule
