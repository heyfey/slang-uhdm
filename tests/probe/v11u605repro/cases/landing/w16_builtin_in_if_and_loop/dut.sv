package p;
  typedef enum {A, B, C} e_t;
  function int f();
    int y;
    int x[$];
    string s;
    y = 0;
    if (x.size > 2) y = 1;
    while (y < s.len) y = y + 1;
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
