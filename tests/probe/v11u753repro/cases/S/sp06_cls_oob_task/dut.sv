package p;
  class c;
    extern task f();
  endclass
  task c::f();
    typedef int q_t[$];
    q_t q;
    $display(0);
  endtask
endpackage
module top;
endmodule
