package p;
  virtual class c #(type KEY_T=int, type DATA_T=int);
    typedef int unsigned size_t;
    extern function new(string name="x", size_t max_size = 256);
    extern virtual function void set_max_size(size_t max_size=256);
    extern virtual function size_t get_max_size();
    pure virtual function size_t size();
    protected size_t m_max_size;
  endclass
  function c::new(string name="x", c::size_t max_size = 256);
    this.m_max_size = max_size;
  endfunction
  function void c::set_max_size(c::size_t max_size=256);
    m_max_size = max_size;
  endfunction
  function c::size_t c::get_max_size();
    return m_max_size;
  endfunction
  class d #(type KEY_T=int, type DATA_T=int) extends c#(KEY_T, DATA_T);
    extern function new(string name="y", size_t max_size = 256);
    extern virtual function size_t size();
    extern protected function void evict_to_max();
  endclass
  function d::new(string name="y", d::size_t max_size = 256);
    super.new(name, max_size);
  endfunction
  function d::size_t d::size();
    return 0;
  endfunction
  function void d::evict_to_max();
    size_t max_size = get_max_size();
  endfunction
endpackage
module top;
  p::d#(int,int) h; initial h = new;
endmodule
