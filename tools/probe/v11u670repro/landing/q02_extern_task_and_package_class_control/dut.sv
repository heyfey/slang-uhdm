package pk;
  class D;
    extern function int g(int n);
  endclass
  function int D::g(int n);
    int k;
    k = n;
    if (k > 2) k--;
    while (k > 0) k = k - 1;
    return k;
  endfunction
endpackage
class C;
  extern task t(input int n, output int r);
endclass
task C::t(input int n, output int r);
  int k;
  k = n;
  if (k > 2) k--;
  while (k > 0) k = k - 1;
  r = k;
endtask
module top;
  C c;
  pk::D d;
endmodule
