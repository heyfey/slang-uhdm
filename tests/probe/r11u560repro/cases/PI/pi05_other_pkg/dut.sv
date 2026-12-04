// two packages in the file, only q imported at file scope
package p;
  int v;
endpackage
package q;
  int u;
endpackage
import q::*;
module top; endmodule
