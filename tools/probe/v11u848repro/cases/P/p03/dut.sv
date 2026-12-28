// v848 grid P: a net \p::q  beside a package p with a parameter q
package p;
  parameter logic q = 1'b1;
endpackage
module top(input logic i, output logic o, output logic o2);
  wire \p::q ;
  assign \p::q = i;
  assign o = \p::q ;
  assign o2 = p::q;
endmodule
