class B;
  int r;
  function new(int a = 1, int b = 2); r = a + b; endfunction
endclass
class D extends B;
  function new();
    super.new(, 5);
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
