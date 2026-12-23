class C;
  int q[$];
  int n;
  extern function void f();
endclass
function void C::f();
  int b = q.size();
  n = b;
endfunction
module top;
  initial begin C c = new; c.f(); end
endmodule
