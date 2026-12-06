class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
virtual class D extends B;
  int x, y;
  function new();
    super.new(4);
  endfunction
endclass
class E extends D;
endclass
module top;
  E o;
  initial o = new;
endmodule
