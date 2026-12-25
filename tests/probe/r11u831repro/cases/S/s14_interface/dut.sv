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

interface ifc;
  S dut;
  int r;
  initial r = (dut.w == null);
endinterface

module top(output int o);
  ifc i();
  assign o = i.r;
endmodule
