package p;
  parameter int W = 1;
endpackage
package p;
  parameter int W = 2;
endpackage
module top;
  import p::*;
  logic [W:0] x;
endmodule
