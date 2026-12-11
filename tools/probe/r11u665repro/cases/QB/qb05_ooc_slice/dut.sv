class C;
  int q[$];
  extern function void f();
endclass
function void C::f();
  int l[$];
  int b = q.size();
  if (b != 0) l = q[0:b-1];
endfunction
module top;
  initial begin C c = new; c.f(); end
endmodule
