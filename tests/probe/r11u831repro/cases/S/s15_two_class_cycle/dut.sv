typedef class E;

class W #(type T = int);
  E e;
  T v;
endclass

class E;
  W #(int) back;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
