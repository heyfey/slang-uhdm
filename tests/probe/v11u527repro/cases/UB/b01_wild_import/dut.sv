parameter int Z = 6;
package p; parameter int Z = 6; endpackage
module c import p::*; ();
  logic [31:Z] v;
endmodule
module top; c u(); endmodule
