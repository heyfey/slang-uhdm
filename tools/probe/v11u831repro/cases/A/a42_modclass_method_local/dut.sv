class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  class M;
    function int f();
      W #(int) w;
      return 1;
    endfunction
  endclass
  M m;
  initial o = 1;
endmodule
