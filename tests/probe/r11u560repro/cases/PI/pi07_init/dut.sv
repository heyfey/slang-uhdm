// initialized variables, wildcard import
package p;
  int v = 5;
  logic [3:0] l = 4'h3;
endpackage
import p::*;
module top; endmodule
