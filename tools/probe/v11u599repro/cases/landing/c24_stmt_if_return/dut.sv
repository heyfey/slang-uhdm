class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    x = 1;
    if (x > 0) return;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
