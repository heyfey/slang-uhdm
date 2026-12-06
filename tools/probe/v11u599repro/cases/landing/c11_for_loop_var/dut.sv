class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    for (int i = 0; i < 3; i++) q[i] = i;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
