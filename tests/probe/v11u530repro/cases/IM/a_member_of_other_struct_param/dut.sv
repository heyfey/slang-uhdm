// v11u530 attack IM: another struct parameter has a member named like the imported parameter
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top(output logic [7:0] o);
  import kp::*;
  typedef struct packed { logic [7:0] A; } c_t;
  localparam c_t L = '{A: 8'h3};
  assign o = L.A;
endmodule
