class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

class S;
  rand W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = dut.randomize() with { w.v == 1; };
endmodule
