// r11u530 grid IM: an imported package pattern parameter with a cast member (ImportedDoubleCastedParameter)
package kp;
  typedef struct packed { logic [95:0] Prefix; } app_t;
  parameter app_t A = '{Prefix: 96'(96'h4c52_5443)};
endpackage
module top(output int o);
  import kp::*;
  assign o = 32'(A.Prefix);
endmodule
