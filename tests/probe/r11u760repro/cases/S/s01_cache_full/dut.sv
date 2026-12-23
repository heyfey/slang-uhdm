package p;
  virtual class cache #(type K=int, type D=int);
    typedef int unsigned size_t;
    extern function new(string name="c", size_t max_size = 256);
    extern virtual function void set_max_size(size_t max_size=256);
    extern virtual function size_t get_max_size();
    pure virtual function size_t size();
    protected size_t m_max_size;
  endclass
  function cache::new(string name="c", cache::size_t max_size = 256);
    this.m_max_size = max_size;
  endfunction
  function void cache::set_max_size(cache::size_t max_size=256);
    m_max_size = max_size;
  endfunction
  function cache::size_t cache::get_max_size();
    return m_max_size;
  endfunction
  class lru #(type K=int, type D=int) extends cache#(K,D);
    extern function new(string name="l", size_t max_size = 256);
    virtual function size_t size();
      return 0;
    endfunction
  endclass
  function lru::new(string name="l", size_t max_size = 256);
    super.new(name, max_size);
  endfunction
endpackage
module top;
  p::lru#(int,int) l;
  initial l = new;
endmodule
