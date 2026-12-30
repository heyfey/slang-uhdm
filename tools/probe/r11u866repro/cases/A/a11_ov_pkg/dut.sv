// abstains (override): a package parameter (golden 64 bits, the package's
// own Rhs)
package pkg; parameter PP = 7; endpackage
module top(input logic a);
  foo #(.W(pkg::PP)) u1(.x(a));
endmodule
