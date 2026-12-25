typedef class B;
class A;
  B b;
endclass
class B;
  A a;
endclass
class W #(type T = int);
  A x;
endclass
class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
