package p;
  class c;
    typedef bit [1:0] m_t;
    int mode;
    function void f();
      m_t mode;
      mode = 2'b01;
    endfunction
    function void g();
      mode = 3;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
