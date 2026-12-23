package p;
  class c;
    typedef int m_t;
    function m_t f(); return 1; endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
