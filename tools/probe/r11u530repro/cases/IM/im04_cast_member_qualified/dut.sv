// r11u530 grid IM: a package-qualified read, no import
package kp;
  typedef struct packed { logic [95:0] Prefix; } app_t;
  parameter app_t A = '{Prefix: 96'(96'h4c52_5443)};
endpackage
module top(output int o);
  assign o = 32'(kp::A.Prefix);
endmodule
