// r11u530 grid IM: an imported pattern parameter with a cast member, a bare member read
package kp;
  typedef struct packed { logic [95:0] Prefix; } app_t;
  parameter app_t A = '{Prefix: 96'(96'h4c52_5443)};
endpackage
module top(output logic [95:0] o);
  import kp::*;
  assign o = A.Prefix;
endmodule
