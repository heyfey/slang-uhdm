// a macro for the actuals, a function call actual, empty actual
`define V 7
class B; int s = 2; endclass
class C extends B; function new(int a, int b = 5, int c = 6); s = a + b + c; endfunction endclass
module top();
  function automatic int f(int x); return x + 1; endfunction
  B o, p, q;
  initial begin
    o = C::new(`V);
    p = C::new(f(2), f(3));
    q = C::new(1, , 3);
    $display(o.s, p.s, q.s);
  end
endmodule
