// v11u530 attack IM: a local struct member named like the parameter, and a real read in a continuous assign
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top(output logic [3:0] o, output logic [7:0] p);
  import kp::*;
  typedef struct packed { logic [3:0] A; } loc_t;
  loc_t x;
  assign x = 4'h5;
  assign o = x.A;
  assign p = A.q;
endmodule
