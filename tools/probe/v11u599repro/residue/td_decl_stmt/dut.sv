class B;
  int r;
  function new(int a = 0); r = a; endfunction
  function void f(); endfunction
endclass
class D extends B;
  int x, y, z;
  function new();
    typedef int T;
    T k;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
