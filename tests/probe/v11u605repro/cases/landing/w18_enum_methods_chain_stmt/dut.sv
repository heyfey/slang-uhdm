package p;
  typedef enum {A, B, C} e_t;
  function int f();
    int y;
    e_t q;
    string s;
    q = q.next;
    y = q.num;
    s = q.name;
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
