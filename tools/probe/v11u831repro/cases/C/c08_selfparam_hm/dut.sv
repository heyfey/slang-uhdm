class W #(type T = int);
  W #(T) next;
endclass
class S;
  W #(int) w;
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
