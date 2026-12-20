package p;
  class c;
    typedef bit m_t;
    function void f();
      m_t b;
      b = 1'b1;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
