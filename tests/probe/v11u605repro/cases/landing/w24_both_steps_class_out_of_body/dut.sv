package p;
  int v;
  class c;
    extern function int f(int v);
  endclass
  function int c::f(int v);
    int y;
    string s;
    y = 0;
    do y = y + 1; while (v > y && y < s.len);
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
