// v11u530 attack IM: a wide imported pattern parameter read only in a task
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top(output logic [7:0] o);
  import kp::*;
  task automatic t(output logic [7:0] r); r = A.q; endtask
  initial t(o);
endmodule
