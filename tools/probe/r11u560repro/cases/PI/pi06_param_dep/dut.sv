// a variable whose type reads a package parameter, explicit import of the variable alone
package p;
  parameter int W = 4;
  logic [W-1:0] x;
endpackage
import p::x;
module top; endmodule
