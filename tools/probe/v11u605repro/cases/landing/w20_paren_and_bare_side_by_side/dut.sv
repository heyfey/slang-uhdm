package p;
  typedef enum {A, B, C} e_t;
  function int f();
    int y;
    int x[$];
    string s;
    y = x.size() + x.size;
    y = y + s.len() + s.len;
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
