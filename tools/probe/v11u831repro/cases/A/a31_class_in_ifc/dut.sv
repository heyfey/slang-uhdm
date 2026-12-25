class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

interface ifc;
  class S;
    W #(int) w;
  endclass
  S dut;
endinterface

module top(output int o);
  ifc i();
  assign o = 1;
endmodule
