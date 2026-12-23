package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    protected T m_context;
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    g_t m_g;
    extern function void tr(zfd::g_t guard);
  endclass
  function void zfd::tr(zfd::g_t guard);
    if (guard == m_g) m_g = null;
  endfunction
endpackage
module top; p::zfd h; initial h = new; endmodule
