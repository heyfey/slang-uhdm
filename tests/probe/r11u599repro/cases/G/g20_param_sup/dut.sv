class B #(int W = 1);
  int r;
  function new(int a = W); r = a; endfunction
endclass
class D #(int N = 2) extends B #(N);
  int x, y;
  function new();
    super.new(N);
  endfunction
endclass
module top;
  D #(3) o;
  initial o = new;
endmodule
