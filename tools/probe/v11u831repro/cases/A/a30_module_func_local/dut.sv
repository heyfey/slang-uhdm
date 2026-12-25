class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

module top(output int o);
  function automatic int f();
    W #(int) w;
    return 1;
  endfunction
  initial o = f();
endmodule
