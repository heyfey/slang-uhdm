class B;
  int r;
  function new(int a = 0); r = a; endfunction
  function void f(); endfunction
endclass
class D extends B;
  int x, y, z, q[3];
  rand int w;
  B h;
  event ev;
  function new();
    int k;
    int m;
    super.new(1);
    y = 2;
  endfunction
  function int g(int v); return v; endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
