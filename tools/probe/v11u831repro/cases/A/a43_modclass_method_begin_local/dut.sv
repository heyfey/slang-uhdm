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
      begin
        W #(int) w;
      end
      return 1;
    endfunction
  endclass
  M m;
  initial begin m = new; o = m.f(); end
endmodule
