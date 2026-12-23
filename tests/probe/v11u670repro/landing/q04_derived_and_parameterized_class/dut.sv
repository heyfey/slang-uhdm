class B;
  int bp;
endclass
class C extends B;
  extern function int f(int n);
endclass
function int C::f(int n);
  int k;
  k = n;
  if (bp > k) k++;
  if (k > 3) k--;
  return k;
endfunction
class P #(int W = 4);
  extern function int g(int n);
endclass
function int P::g(int n);
  int k;
  k = n;
  if (k > W) k--;
  while (k > 0) k--;
  return k;
endfunction
module top;
  C c;
  P #(8) p;
endmodule
