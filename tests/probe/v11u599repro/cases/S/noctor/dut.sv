class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
endclass
class E extends D;
  function new();
    super.new();
    x = 3;
  endfunction
endclass
module top;
  E o;
  initial o = new;
endmodule
