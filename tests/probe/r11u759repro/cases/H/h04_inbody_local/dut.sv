package p;
  class c;
    typedef bit [1:0] m_t;
    function void f();
      m_t mode;
      mode = 2'b01;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
