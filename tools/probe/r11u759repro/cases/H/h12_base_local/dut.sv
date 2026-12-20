package p;
  class b;
    typedef bit [1:0] m_t;
  endclass
  class c extends b;
    function void f();
      m_t mode;
      mode = 2'b01;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
