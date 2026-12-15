package p;
  class pg #(type T=int);
    T m_context;
  endclass
  typedef pg#(int) pkg_g_t;
  class zfd;
    typedef pg#(int) g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
  pkg_g_t pv;
endpackage
module top; endmodule
