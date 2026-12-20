package p;
  class c;
    typedef byte m_t;
    function m_t f(); return 8'd1; endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
