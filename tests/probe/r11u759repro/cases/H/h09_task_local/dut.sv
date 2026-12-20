package p;
  class c;
    typedef bit [1:0] m_t;
    task t();
      m_t mode;
      mode = 2'b01;
    endtask
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
