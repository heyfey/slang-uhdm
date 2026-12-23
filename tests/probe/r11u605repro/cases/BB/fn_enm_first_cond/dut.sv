package p;
  typedef enum {A, B} e_t;
  function void f();
    e_t q;
    int x[$];
    int y;
    string z;
    q = A;
    if (q.first == 0) y = 1;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
