package b;
`include "inc_b.svh"
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
