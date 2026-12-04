// C::new with signal and expression actuals
class B; int s = 2; endclass
class C extends B; function new(int v, int w); s = v + w; endfunction endclass
module top();
  B o;
  int x = 3;
  logic [3:0] y;
  initial begin
    y = 4'd5;
    o = C::new(x, y + 1);
    $display(o.s);
  end
endmodule
