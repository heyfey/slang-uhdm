package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(int) g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
  typedef pg#(int) pkg_g_t;
endpackage
module top; endmodule
