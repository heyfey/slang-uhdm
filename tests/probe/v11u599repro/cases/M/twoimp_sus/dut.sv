package P;
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, z;
  function new();
    super.new(1);
    y = 2;
  endfunction
endclass
endpackage
module m1;
  import P::*;
  D o;
  initial o = new;
endmodule
module m2;
  import P::*;
  D o;
  initial o = new;
endmodule
module top;
  m1 a();
  m2 b();
endmodule
