package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    protected T m_context;
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  class zel; int q; endclass
  class zfd;
    typedef zel a_t;
    typedef zel g_t;
    extern function void tr(a_t x, g_t guard);
  endclass
  function void zfd::tr(a_t x, g_t guard);
  endfunction
endpackage
module top; endmodule
