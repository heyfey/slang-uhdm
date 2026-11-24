// v11u530 attack IM: a wide imported pattern parameter's member as a function argument in a continuous assign
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top(output logic [7:0] o);
  import kp::*;
  function automatic logic [7:0] inc(input logic [7:0] x); return x + 1; endfunction
  assign o = inc(A.q);
endmodule
