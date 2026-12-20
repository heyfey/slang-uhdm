package pk;
  class c;
    typedef bit [1:0] m_t;
    task t(output m_t b); b = 1; endtask
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
