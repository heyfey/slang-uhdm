// v11u530 attack IM: a wide imported pattern parameter read inside a module function
package kp;
  typedef struct packed { logic [95:0] P; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443)};
endpackage
module top(output int o);
  import kp::*;
  function automatic int f();
    return 32'(A.P);
  endfunction
  assign o = f();
endmodule
