module p;
endmodule
package p;
  parameter int W = 2;
endpackage
module top;
  logic [p::W:0] x;
endmodule
