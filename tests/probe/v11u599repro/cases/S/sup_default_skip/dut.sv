class B;
  int r;
  function new(int a = 0, int b = 1); r = a + b; endfunction
endclass
class D extends B;
  int y;
  function new();
    super.new(, 3);
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
