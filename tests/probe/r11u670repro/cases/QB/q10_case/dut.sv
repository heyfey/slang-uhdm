class C;
  int q[$];
  int n;
  extern function void f(int a);
endclass
function void C::f(int a);
  int b = q.size();
  case (b)
    0: n = 1;
    default: n = 2;
  endcase
endfunction
module top;
  initial begin C c = new; c.f(1); end
endmodule
