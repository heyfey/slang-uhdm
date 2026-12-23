class O;
  class I;
    extern function int f(int a);
  endclass
endclass
function int O::I::f(int a);
  int b;
  b = a;
  if (b > 1) b--;
  return b;
endfunction
module top;
  initial begin O::I c = new; void'(c.f(2)); end
endmodule
