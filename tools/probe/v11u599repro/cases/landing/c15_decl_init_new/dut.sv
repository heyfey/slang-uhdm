class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    x = 1;
    y = 2;
  endfunction
endclass
module top;
  D o = new;
  initial $display(o.x);
endmodule
