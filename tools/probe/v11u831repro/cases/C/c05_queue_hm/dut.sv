class D;
  D next[$];
endclass
class W #(type T = int);
  D d[$];
endclass
class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
