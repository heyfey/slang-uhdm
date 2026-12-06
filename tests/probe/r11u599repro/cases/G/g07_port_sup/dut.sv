class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  function new(int c);
    super.new();
  endfunction
endclass
module top;
  D o;
  initial o = new(1);
endmodule
