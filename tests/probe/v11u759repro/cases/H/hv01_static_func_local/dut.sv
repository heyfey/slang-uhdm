package pk;
  class c;
    typedef bit [1:0] m_t;
    static function int f(); m_t x; x = 1; return x; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
