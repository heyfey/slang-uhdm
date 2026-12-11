class C;
  extern function int f(int a);
endclass
function int C::f(int a);
  int b;
  b = a;
  return b + 1;
endfunction
module top;
  initial begin C c = new; void'(c.f(2)); end
endmodule
