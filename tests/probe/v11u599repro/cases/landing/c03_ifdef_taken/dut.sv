`define A
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    `ifdef A
    x = 1;
    `endif
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
