package p;
  virtual class pgb;
    pure virtual function void do_trigger();
  endclass
  class pg #(type T=int) extends pgb;
    typedef pg#(T) this_type;
    static this_type m_pending[$];
    protected T m_context;
    extern function new(string name, pg::T ctxt);
    extern virtual function void do_trigger();
    extern function pg::T get_context();
  endclass
  function pg::new(string name, pg::T ctxt);
    this.m_context = ctxt;
    m_pending.push_back(this);
  endfunction
  function pg::T pg::get_context();
    return this.m_context;
  endfunction
  function void pg::do_trigger();
    m_context.cb(this);
  endfunction
  class sb;
    typedef pg#(sb) g_t;
    protected g_t m_g;
    function void cb(g_t guard); endfunction
  endclass
  class fd;
    typedef pg#(fd) g_t;
    g_t m_g;
    function void cb(g_t guard); endfunction
  endclass
endpackage
module top; endmodule
