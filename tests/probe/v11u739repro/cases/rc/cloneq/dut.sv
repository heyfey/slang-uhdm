package p;
  typedef bit [7:0] w_t;
  class host_c;
    extern function int f(int h);
  endclass
  function int host_c::f(int h);
    w_t loc;
    loc = h;
    return loc;
  endfunction
endpackage
package q;
  import p::*;
  class user_c;
    host_c c;
  endclass
endpackage
module top;
  import q::*;
  user_c d;
endmodule
