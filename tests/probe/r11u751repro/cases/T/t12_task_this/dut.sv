package p;
  class g #(type T=int);
    protected T m;
    task t();
      m.h(this);
    endtask
  endclass
endpackage
module top; endmodule
