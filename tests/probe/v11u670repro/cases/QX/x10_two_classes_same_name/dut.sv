class A;
  extern function int f(int a);
endclass
class B;
  extern function int f(int a);
endclass
function int A::f(int a);
  int b;
  b = a;
  if (b > 1) b--;
  return b;
endfunction
function int B::f(int a);
  int c;
  c = a;
  while (c > 1) c--;
  return c;
endfunction
module top;
  initial begin A x = new; B y = new; void'(x.f(2)); void'(y.f(3)); end
endmodule
