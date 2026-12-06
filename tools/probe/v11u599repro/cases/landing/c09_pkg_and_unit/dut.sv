package p;
  class P;
    int x, y;
    function new();
      x = 1;
      y = 2;
    endfunction
  endclass
endpackage
class U;
  int x, y;
  function new();
    int k;
    k = 1;
    y = 2;
  endfunction
endclass
module top;
  p::P a;
  U b;
  initial begin a = new; b = new; end
endmodule
