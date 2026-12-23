class C;
  int q[$];
  int n;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b = q.size();
  n = (b != 0) ? 1 : 0;
endfunction
module top;
  initial begin C c = new; c.f(1); end
endmodule
