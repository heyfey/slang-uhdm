class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

class S;
  static W #(int) w;
endclass

module top(output int o);
  initial o = (S::w == null);
endmodule
