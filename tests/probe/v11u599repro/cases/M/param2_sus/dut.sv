class B #(int N = 1);
  int r;
  function new(int a = 0); r = a + N; endfunction
endclass
class D #(int M = 2) extends B #(M);
  int x, y, z;
  function new();
    super.new(1);
    y = 2;
  endfunction
endclass
module top;
  D #(3) o3;
  D #(4) o4;
  initial begin o3 = new; o4 = new; end
endmodule
