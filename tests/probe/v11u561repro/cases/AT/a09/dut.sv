// no constructor declared: C::new, C::new()
class B; int s = 2; endclass
class C extends B; int t = 4; endclass
module top();
  B o, p;
  initial begin
    o = C::new;
    p = C::new();
    $display(o.s, p.s);
  end
endmodule
