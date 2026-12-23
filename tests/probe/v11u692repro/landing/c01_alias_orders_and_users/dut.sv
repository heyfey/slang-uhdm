package p;
  class sh; int v; endclass
  class sg; int w; endclass
  class ty;
    typedef sh s_t;
    typedef sg g_t;
  endclass
  class ab;
    typedef ty::s_t a_t;
    a_t m;
    function a_t get(); return m; endfunction
  endclass
  class zz;
    typedef ty::s_t z_t;
    typedef ty::g_t y_t;
    z_t m;
    y_t n;
    function void set(z_t x); m = x; endfunction
  endclass
  class mm;
    typedef ty::g_t first_t;
    first_t f;
  endclass
  class un;
    typedef ty::s_t unused_t;
    int k;
  endclass
endpackage
module top;
  import p::*;
  ab h0;
  zz h1;
  mm h2;
  un h3;
endmodule
