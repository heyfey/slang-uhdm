// a typedef-typed variable, explicit import of the variable alone
package p;
  typedef logic [7:0] T;
  T t;
endpackage
import p::t;
module top; endmodule
