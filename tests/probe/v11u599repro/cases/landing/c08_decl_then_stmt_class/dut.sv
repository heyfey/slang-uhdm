class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D1 extends B;
  int x, y;
  function new();
    int k;
    k = 1;
    y = 2;
  endfunction
endclass
class D2 extends B;
  int x, y;
  function new();
    x = 1;
    y = 2;
  endfunction
endclass
module top;
  D1 o1;
  D2 o2;
  initial begin o1 = new; o2 = new; end
endmodule
