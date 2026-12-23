package p;
  class g #(type T=int);
    T m;
    extern task st(T c);
  endclass
  task g::st(T c);
    m = c;
  endtask
endpackage
module top; endmodule
