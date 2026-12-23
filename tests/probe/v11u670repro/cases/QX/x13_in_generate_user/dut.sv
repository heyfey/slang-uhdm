class C;
  extern function int f(int a);
endclass
function int C::f(int a);
  int b;
  b = a;
  if (b > 1) b--;
  return b;
endfunction
module top;
  for (genvar g = 0; g < 3; g++) begin : gb
    initial begin C c = new; void'(c.f(g)); end
  end
endmodule
