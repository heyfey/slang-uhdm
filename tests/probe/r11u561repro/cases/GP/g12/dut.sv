// named actual C#(.T(2))::new(.v(1)) and a parameterized class name used twice
class B; int s = 2; endclass
class C #(int T = 1) extends B; function new(int v = 0); s = T + v; endfunction endclass
module top();
  B o, p;
  initial begin
    o = C#(.T(2))::new(.v(1));
    p = C#(2)::new;
    $display(o.s, p.s);
  end
endmodule
