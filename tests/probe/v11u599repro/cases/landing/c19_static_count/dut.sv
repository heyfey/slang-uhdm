class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  static int cnt;
  function new();
    cnt = cnt + 1;
    y = cnt;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
