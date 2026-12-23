package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    protected T m_context;
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  class zsb;
    typedef pg#(zsb) g_t;
  endclass
  class zfd;
    extern function new();
  endclass
  function zfd::new();
    zsb::g_t rq;
  endfunction
endpackage
module top; endmodule
