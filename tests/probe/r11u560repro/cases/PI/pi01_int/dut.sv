// a file-scope wildcard import of a package declared in the same file
package p;
  int v;
endpackage
import p::*;
module top; endmodule
