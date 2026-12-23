class C;
  extern function int f(int a = 4);
endclass
function int C::f(int a = 4);
  int b;
  b = a;
  if (b > 1) b++;
  return b;
endfunction
module top;
  initial begin C c = new; void'(c.f()); end
endmodule
