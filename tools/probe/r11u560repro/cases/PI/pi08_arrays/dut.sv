// container variables of a package imported at file scope
package p;
  int q[$];
  int d[];
  int aa[int];
  int fa[2];
  logic [3:0] m [4];
endpackage
import p::*;
module top; endmodule
