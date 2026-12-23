typedef class D;
class U;
  D d;
  int y;
  function new();
    d = new;
    y = 2;
  endfunction
endclass
class D;
  int x, y;
  function new();
    x = 1;
    y = 2;
  endfunction
endclass
module top;
  U o;
  initial o = new;
endmodule
