class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  function new();
    super.new();
    x = 1;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
