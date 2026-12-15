package p;
  class g #(type T=int);
    protected T m;
    int x;
    extern task f();
  endclass
  task g::f();
    m.h(this);
  endtask
endpackage
module top; endmodule
