package p;
  class D;
    D next;
  endclass

  class W #(type T = int);
    D d;
    T v;
  endclass

  class S;
    W #(int) w;
  endclass

  S dut;
endpackage

module top(output int o);
  initial o = (p::dut.w == null);
endmodule
