class C;
  int q[$];
  int n;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b = q.size();
  begin
    if (b != 0) q.delete();
  end
endfunction
module top;
  initial begin C c = new; c.f(1); end
endmodule
