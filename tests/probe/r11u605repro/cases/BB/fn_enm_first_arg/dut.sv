package p;
  typedef enum {A, B} e_t;
  function void f();
    e_t q;
    int x[$];
    int y;
    string z;
    q = A;
    $display(q.first);
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
