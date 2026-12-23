// v11u530 attack IM: the body never reads the parameter A, only a member named A of a local struct
package kp;
  typedef struct packed { logic [95:0] P; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443)};
endpackage
module top(output logic [3:0] o);
  import kp::*;
  typedef struct packed { logic [3:0] A; } loc_t;
  loc_t x;
  assign x = 4'h5;
  assign o = x.A;
endmodule
