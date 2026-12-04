// multi-line call with comments and spaces in the class scope
class B; int s = 2; endclass
class C #(int T = 1) extends B; function new(int v, int w = 0); s = T + v + w; endfunction endclass
module top();
  B o;
  initial begin
    o = C /* the class */ # ( 4 )
          :: new (
            1 ,
            2 );
    $display(o.s);
  end
endmodule
