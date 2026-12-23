class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  function new();
    super.new(3);
    x = 1;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
