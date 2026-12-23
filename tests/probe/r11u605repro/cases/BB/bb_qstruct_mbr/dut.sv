package p;
  typedef struct {int max; int size;} s_t;
  function void f();
    int y;
    int x[$];
    s_t q[$];
    y = q[0].size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
