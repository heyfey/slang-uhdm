package p;
  int a;
endpackage
package q;
  int c;
  logic [7:0] d;
endpackage
import p::*;
module top;
  initial begin a = 1; q::c = 2; end
endmodule
