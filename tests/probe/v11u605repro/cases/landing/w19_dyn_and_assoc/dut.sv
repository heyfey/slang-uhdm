package p;
  typedef enum {A, B, C} e_t;
  function int f();
    int y;
    int d[];
    int m[string];
    y = d.size + m.num;
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
