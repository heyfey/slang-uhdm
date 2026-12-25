typedef class D;
typedef D dt;
class D;
  dt next;
endclass
class W #(type T = int);
  dt d;
endclass
class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
