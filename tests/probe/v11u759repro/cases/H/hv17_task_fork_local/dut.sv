package pk;
  class c;
    typedef bit [1:0] m_t;
    task t(); fork begin m_t x; x = 1; end join endtask
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
