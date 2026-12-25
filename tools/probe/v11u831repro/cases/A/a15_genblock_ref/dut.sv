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
  if (1) begin : g
    S dut;
  end
  initial o = (g.dut.w == null);
endmodule
