package p;
  virtual class pgb;
    local process m_target_process;
    extern function process get_process();
    extern function process clear();
  endclass
  function process pgb::get_process();
    return m_target_process;
  endfunction
  function process pgb::clear();
    clear = m_target_process;
    m_target_process = null;
  endfunction
  class pg #(type T=int) extends pgb;
    typedef pg#(T) this_type;
    protected T m_context;
    extern virtual function void do_trigger();
    extern function T get_context();
    function new(string name, T ctxt);
      m_context = ctxt;
    endfunction
  endclass
  function void pg::do_trigger();
    m_context.tr(this);
  endfunction
  function pg::T pg::get_context();
    return this.m_context;
  endfunction
  class sq #(type R=int);
    function new(string name=""); endfunction
    virtual task start(int a); endtask
  endclass
  virtual class fd extends sq #(int);
    semaphore m_mx;
    typedef pg#(fd) g_t;
    g_t m_g;
    extern function new(string name="");
    extern virtual task lk();
    extern virtual function void ul();
    extern virtual task start(int a);
    extern function void tr(g_t guard);
  endclass
  function fd::new(string name="");
    super.new(name);
    m_mx = new(1);
  endfunction
  task fd::lk();
    g_t l = new("x", this);
    m_mx.get(1);
    m_g = l;
  endtask
  function void fd::ul();
    if (m_g == null) return;
    m_mx.put(1);
    void'(m_g.clear());
  endfunction
  task fd::start(int a);
    bit s;
    if ((m_g == null) || (m_g.get_process() != process::self())) begin
      lk();
      s = 1;
    end
    super.start(a);
    if (s) ul();
  endtask
  function void fd::tr(g_t guard);
    if (guard == m_g) ul();
  endfunction
endpackage
module top; endmodule
