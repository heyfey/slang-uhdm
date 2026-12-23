// a declaration initializer C c = C::new(3)
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  initial begin
    B o = C::new(3);
    $display(o.s);
  end
endmodule
