// K1: an extern function prototype with no out-of-block body, in a package
package p;
  class c;
    extern function int f(int a);
  endclass
endpackage
module top;
  p::c h;
endmodule
