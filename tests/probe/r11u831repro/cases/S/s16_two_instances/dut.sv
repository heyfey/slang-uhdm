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

module leaf(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule

module top(output int o1, output int o2);
  leaf a(o1);
  leaf b(o2);
endmodule
