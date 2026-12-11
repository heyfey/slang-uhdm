class C;
  int q[$];
  extern function void f();
endclass
function void C::f();
  int b = 3;
  if (b != 0) q.delete();
endfunction
module top;
  initial begin C c = new; c.f(); end
endmodule
