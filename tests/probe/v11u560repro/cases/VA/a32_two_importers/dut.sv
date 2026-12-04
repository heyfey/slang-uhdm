package p;
  int v;
endpackage
package q1;
  import p::*;
  int c1;
endpackage
package q2;
  import p::*;
  int c2;
endpackage
import q1::*;
module top;
  initial begin c1 = 1; q2::c2 = 2; end
endmodule
