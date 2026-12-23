package p0;
  int z;
endpackage
import p0::*;
package p;
  int a;
endpackage
import p::*;
module top;
  initial a = z;
endmodule
