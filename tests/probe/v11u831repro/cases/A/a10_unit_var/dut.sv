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

module top(output int o);
  initial o = (dut.w == null);
endmodule
