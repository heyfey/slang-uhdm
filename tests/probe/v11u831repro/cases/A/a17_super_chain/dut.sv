class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class B;
  W #(int) w;
endclass

class S extends B;
  function bit isnull();
    return super.w == null;
  endfunction
endclass

module top(output int o);
  S dut;
  initial o = (dut.w == null);
endmodule
