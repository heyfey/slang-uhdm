package p;
  class D;
    D next;
  endclass

  class W #(type T = int);
    D d;
    T v;
  endclass

  W #(int) pw;
endpackage

module top(output int o);
  initial o = (p::pw == null);
endmodule
