package p;
  class c;
    typedef bit [1:0] m_t;
    function void f();
      m_t a;
      m_t b;
      a = 2'b01;
      b = a;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
