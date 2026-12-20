package p;
  typedef logic [3:0] nib_t;
  virtual class base;
    typedef int unsigned size_t;
    typedef bit [7:0] key_t;
    typedef logic sc_t;
    typedef enum { A, B } e_t;
    size_t m_max;
    key_t m_key;
    sc_t m_flag;
    e_t m_e;
    nib_t m_nib;
    static size_t s_count;
    rand key_t r_key;
    pure virtual function size_t size();
    pure virtual function key_t key(size_t idx);
    pure virtual function nib_t nib();
    pure virtual function e_t kind();
    virtual function size_t max();
      return m_max;
    endfunction
  endclass
  class derived extends base;
    size_t m_cur;
    key_t m_last;
    function new();
      m_cur = 0;
    endfunction
    virtual function size_t size();
      return m_cur;
    endfunction
    virtual function key_t key(size_t idx);
      return m_last;
    endfunction
    virtual function nib_t nib();
      return m_nib;
    endfunction
    virtual function e_t kind();
      return m_e;
    endfunction
  endclass
endpackage
module top;
  import p::*;
  derived d;
  initial begin
    d = new;
    $display("%0d %0d %0d", d.size(), d.key(0), d.max());
  end
endmodule
