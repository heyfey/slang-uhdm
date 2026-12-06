package p;
  typedef enum {A, B} e_t;
  class c;
    extern function void f();
  endclass
  function void c::f();
    e_t q;
    int x[$];
    int y;
    string z;
    q = A;
    y = q.first;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
