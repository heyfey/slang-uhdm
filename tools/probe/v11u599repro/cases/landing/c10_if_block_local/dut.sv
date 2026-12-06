class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    if (r > 0) begin
      int k;
      k = 1;
      x = k;
    end
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
