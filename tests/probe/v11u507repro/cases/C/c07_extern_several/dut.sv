package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    int x = 1, y = x;
    string s = "a";
    if (y) x = 3;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
