package p;
  class g #(type T=int);
    protected T m;
    int x;
    extern task f();
  endclass
  task g::f();
    m.h(1);
  endtask
endpackage
module top; endmodule
