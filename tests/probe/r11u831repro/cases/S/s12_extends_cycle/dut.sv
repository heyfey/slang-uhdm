class B;
  B peer;
endclass

class W #(type T = int) extends B;
  T v;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
