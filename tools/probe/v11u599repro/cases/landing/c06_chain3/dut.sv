class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class M extends B;
  int m;
  function new();
    super.new();
    m = 1;
  endfunction
endclass
class D extends M;
  int x;
  function new();
    super.new();
    x = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
