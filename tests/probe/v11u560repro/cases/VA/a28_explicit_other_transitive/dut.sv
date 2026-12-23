package p;
  int v;
  int w;
endpackage
package q;
  import p::w;
  int c;
endpackage
import q::*;
module top;
  initial begin c = 1; p::v = 2; end
endmodule
