package p;
  class c;
    typedef logic [3:0] m_t;
    function void f();
      m_t mode;
      mode = 4'd1;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
