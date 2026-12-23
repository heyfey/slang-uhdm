package p;
  class c;
    typedef bit [1:0] m_t;
    m_t x;
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
