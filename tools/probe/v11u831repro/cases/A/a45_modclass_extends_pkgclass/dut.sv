class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class B;
  function int f();
    W #(int) w;
    return 1;
  endfunction
endclass

module top(output int o);
  class M extends B;
  endclass
  M m;
  initial begin m = new; o = m.f(); end
endmodule
