package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    protected T m_context;
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  class zel; int q; endclass
  typedef zel pkg_c_t;
  class zfd;
    typedef zel g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
