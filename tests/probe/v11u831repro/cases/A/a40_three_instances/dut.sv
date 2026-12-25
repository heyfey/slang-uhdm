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

module leaf(output int r);
  S dut;
  initial r = (dut.w == null);
endmodule

module top(output int o);
  int r0, r1, r2;
  leaf l0(.r(r0));
  leaf l1(.r(r1));
  leaf l2(.r(r2));
  assign o = r0 + r1 + r2;
endmodule
