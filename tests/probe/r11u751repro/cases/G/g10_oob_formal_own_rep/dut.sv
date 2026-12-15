package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    protected T m_context;
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  class fd;
    typedef pg#(fd) g_t;
    extern function void tr(g_t guard);
  endclass
  function void fd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
