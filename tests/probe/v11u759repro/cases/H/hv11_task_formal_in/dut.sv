package pk;
  class c;
    typedef bit [1:0] m_t;
    task t(input m_t a); endtask
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
