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

module top(output int o);
  S dut;
  int w;
  initial begin
    w = 1;
    o = (dut.w == null);
  end
endmodule
