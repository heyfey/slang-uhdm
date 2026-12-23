package p;
  typedef bit [27:0] f_t;
  parameter f_t ON = (1<<3);
  parameter f_t ALL = ON;
  function f_t f();
    f_t v;
    v = ALL;
    return v;
  endfunction
endpackage
import p::*;
module top;
endmodule
