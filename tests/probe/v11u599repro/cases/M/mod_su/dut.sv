module top;
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, z;
  function new();
    super.new(1);
  endfunction
endclass
  D o;
  initial o = new;
endmodule
