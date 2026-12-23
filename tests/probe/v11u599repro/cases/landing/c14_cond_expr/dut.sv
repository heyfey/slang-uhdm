class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    x = (r > 0) ? 1 : 2;
    y = x + 1;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
