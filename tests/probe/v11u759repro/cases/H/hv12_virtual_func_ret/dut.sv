package pk;
  class c;
    typedef bit [1:0] m_t;
    virtual function m_t f(); return 1; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
