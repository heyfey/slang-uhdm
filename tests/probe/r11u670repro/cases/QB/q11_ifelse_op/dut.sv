class C;
  int q[$];
  int n;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b = q.size();
  if (b != 0) n = 1;
  else n = 2;
endfunction
module top;
  initial begin C c = new; c.f(1); end
endmodule
