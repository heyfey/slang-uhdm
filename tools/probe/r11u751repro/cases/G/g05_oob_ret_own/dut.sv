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
    extern function g_t tr();
  endclass
  function zfd::g_t zfd::tr();
    return null;
  endfunction
endpackage
module top; endmodule
