package p;
  class g #(type T=int);
    T m;
    extern task st(g::T c);
  endclass
  task g::st(g::T c);
    m = c;
  endtask
endpackage
module top; endmodule
