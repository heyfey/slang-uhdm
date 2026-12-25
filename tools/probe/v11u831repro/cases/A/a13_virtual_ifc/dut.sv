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
endinterface

module top(output int o);
  ifc i();
  virtual ifc vi = i;
  initial o = (vi.dut.w == null);
endmodule
