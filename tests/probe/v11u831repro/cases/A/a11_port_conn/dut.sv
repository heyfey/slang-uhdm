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

module child(input S s, output int o);
  initial o = (s.w == null);
endmodule

module top(output int o);
  S dut;
  child c(.s(dut), .o(o));
endmodule
