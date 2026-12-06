package p;
  typedef enum {A, B} e_t;
  function void f();
    int y;
    int x[$];
    e_t q;
    y = q.num;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
