package p;
  typedef bit [3:0] f_t;
  parameter f_t ON = 4'b0011;
  parameter f_t ALL = ON;
endpackage
import p::*;
class env;
  function int f();
    return ALL;
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
