class D;
  D next;
endclass
class W #(int N = 1);
  D d;
endclass
class S;
  W #(2) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
