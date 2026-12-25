class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  class S;
    W #(int) w;
    function bit isnull();
      return w == null;
    endfunction
  endclass
  S dut;
  initial o = dut.isnull();
endmodule
