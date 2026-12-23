// v11u530 attack IM: imported package pattern parameter, member width 65, read in a continuous assign
package kp;
  typedef struct packed { logic [64:0] m; logic [3:0] t; } s_t;
  parameter s_t A = '{m: 65'(5), t: 4'h3};
endpackage
module top(output logic [3:0] o);
  import kp::*;
  assign o = A.t;
endmodule
