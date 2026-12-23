class C;
  int m;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b;
  b = a;
  do b--; while (b > m);
endfunction
module top;
  initial begin C c = new; c.f(2); end
endmodule
