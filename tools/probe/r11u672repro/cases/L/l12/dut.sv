package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
interface ifc;
  p::t [1:0][7:0] x;
endinterface
module dut ();
  ifc i ();
endmodule
