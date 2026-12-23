class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    x = 1;
    y = 2;
  endfunction
endclass
class E extends D;
  int z;
endclass
module top;
  E o;
  initial o = new;
endmodule
