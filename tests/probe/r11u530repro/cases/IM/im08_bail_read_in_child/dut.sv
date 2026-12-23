// r11u530 grid IM: a wide pattern parameter imported by two modules, read only in the child
package kp;
  typedef struct packed { logic [95:0] Prefix; } app_t;
  parameter app_t A = '{Prefix: 96'(96'h4c52_5443)};
endpackage
module foo import kp::*; (output int o);
  assign o = 32'(A.Prefix);
endmodule
module top import kp::*; (output int o);
  foo f(.o(o));
endmodule
