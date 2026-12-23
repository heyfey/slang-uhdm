class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    super.new();
    begin
      int k;
      k = 1;
      x = k;
    end
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
