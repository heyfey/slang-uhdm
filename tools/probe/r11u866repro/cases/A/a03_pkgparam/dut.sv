// abstains: a package parameter (the known writer is not golden's either)
package pkg; parameter PP = 7; endpackage
module top(input logic a);
  foo u1(.x(pkg::PP));
endmodule
