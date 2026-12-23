// v11u530 attack IM: a wide imported parameter's member read only in a port's packed dimension
package kp;
  typedef struct packed { logic [95:0] P; int unsigned q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8};
endpackage
module top import kp::*; (output logic [A.q-1:0] o);
  assign o = '0;
endmodule
