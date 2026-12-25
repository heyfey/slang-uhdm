class D;
  D next;
endclass
class W #(type T = int);
  T v;
endclass
class S;
  W #(D) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
