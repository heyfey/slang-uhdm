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
  class M;
    S dut;
    function bit isnull();
      return dut.w == null;
    endfunction
  endclass
  M m;
  initial o = m.isnull();
endmodule
