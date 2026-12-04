// a file-scope explicit import: only the imported variable
package p;
  int v;
  int w;
endpackage
import p::v;
module top; endmodule
