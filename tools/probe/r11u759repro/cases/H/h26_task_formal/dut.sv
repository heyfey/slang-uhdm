package p;
  class c;
    typedef logic [3:0] m_t;
    task t(input m_t a, output m_t b); b = a; endtask
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
