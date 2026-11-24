// v11u530 attack IM: a wide imported pattern parameter read only inside a localparam expression
package kp;
  typedef struct packed { logic [95:0] P; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443)};
endpackage
module top(output int o);
  import kp::*;
  localparam int W = 32'(A.P) + 1;
  assign o = W;
endmodule
