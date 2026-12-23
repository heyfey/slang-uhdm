package p;
  typedef bit [1:0] m_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    m_t x;
    x = 2'b01;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
