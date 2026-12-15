package pk;
  class item;
    int v;
  endclass
  class zfd;
    typedef item g_t;
    typedef g_t q_t[$];
    function g_t get(g_t a, input q_t b);
      return a;
    endfunction
    task put(g_t a);
    endtask
  endclass
  class pg;
    typedef zfd::g_t h_t;
    function zfd::g_t pass(zfd::g_t x, h_t y);
      return x;
    endfunction
    task send(zfd::g_t x);
    endtask
  endclass
  class par #(type T = int);
    T m;
    function T id(T a);
      return a;
    endfunction
  endclass
  class use_c;
    par #(zfd::g_t) p;
    function void f(par #(zfd::g_t) q);
    endfunction
  endclass
endpackage
module top ();
  import pk::*;
  pg o;
  use_c u;
endmodule
