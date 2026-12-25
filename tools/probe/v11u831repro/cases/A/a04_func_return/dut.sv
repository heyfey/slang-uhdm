class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  function automatic W #(int) f();
    return null;
  endfunction
  initial o = (f() == null);
endmodule
