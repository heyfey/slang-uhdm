class C;
  int q[$];
  int n;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b = q.size();
  while (n != 0) n = b;
endfunction
module top;
  initial begin C c = new; c.f(1); end
endmodule
