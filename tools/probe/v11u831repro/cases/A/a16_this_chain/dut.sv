class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class S;
  W #(int) w;
  function bit isnull();
    return this.w == null;
  endfunction
endclass

module top(output int o);
  S dut;
  initial o = dut.isnull();
endmodule
