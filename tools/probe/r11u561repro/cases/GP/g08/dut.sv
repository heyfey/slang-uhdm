// nested class Outer::Inner::new
class Outer;
  class Inner; int s; function new(int v); s = v; endfunction endclass
endclass
module top();
  Outer::Inner o;
  initial begin
    o = Outer::Inner::new(6);
    $display(o.s);
  end
endmodule
