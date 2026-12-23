package p;
  class c;
    typedef int unsigned size_t;
  endclass
  class d extends c;
    task t(size_t n); endtask
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
