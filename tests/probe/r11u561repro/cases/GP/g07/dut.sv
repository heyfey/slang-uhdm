// default actuals: new(int a = 1, int b = 2) called with one
class B; int s = 2; endclass
class C extends B; function new(int a = 1, int b = 2); s = a + b; endfunction endclass
module top();
  B o, p;
  initial begin
    o = C::new(5);
    p = C::new();
    $display(o.s, p.s);
  end
endmodule
