class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class O;
  class D extends B;
    int x, y, z;
    function new();
    super.new(1);
    endfunction
  endclass
  D d;
  function new(); d = new; endfunction
endclass
module top;
  O o;
  initial o = new;
endmodule
