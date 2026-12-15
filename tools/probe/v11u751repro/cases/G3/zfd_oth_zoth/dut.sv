package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  class zel; int q; endclass
  class zoth;
    typedef zel o_t;
  endclass
  class zfd;
    typedef zel g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
