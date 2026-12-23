package p;
  int a;
  int b;
endpackage
package q;
  import p::a;
  int c;
endpackage
import q::*;
module top;
  initial c = 1;
endmodule
