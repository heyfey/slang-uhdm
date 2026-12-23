package p;
  class cache #(type K=int);
    typedef int unsigned size_t;
    extern function size_t get_max_size();
    protected size_t m_max_size;
  endclass
  function cache::size_t cache::get_max_size();
    return m_max_size;
  endfunction
endpackage
module top;
  p::cache#(int) l;
  initial l = new;
endmodule
