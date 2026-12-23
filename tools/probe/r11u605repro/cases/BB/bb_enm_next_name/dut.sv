package p;
  typedef enum {A, B} e_t;
  function void f();
    int y;
    int x[$];
    string z;
    e_t q;
    z = q.next.name;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
