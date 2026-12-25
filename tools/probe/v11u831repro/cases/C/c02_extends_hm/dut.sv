class W #(type T = int) extends B;
endclass
class B;
  W #(int) back;
endclass
class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
