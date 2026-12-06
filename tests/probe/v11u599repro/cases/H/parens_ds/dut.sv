class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, z;
  function new();
    int k;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
