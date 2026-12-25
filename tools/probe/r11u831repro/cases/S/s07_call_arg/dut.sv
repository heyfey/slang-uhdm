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
  S dut;
  function automatic int f(W #(int) x);
    return x == null;
  endfunction
  function void g();
    o = f(dut.w);
  endfunction
  initial g();
endmodule
