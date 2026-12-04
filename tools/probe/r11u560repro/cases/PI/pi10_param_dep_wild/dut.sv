// a variable whose type reads a package parameter, wildcard import
package p;
  parameter int W = 4;
  logic [W-1:0] x;
endpackage
import p::*;
module top; endmodule
