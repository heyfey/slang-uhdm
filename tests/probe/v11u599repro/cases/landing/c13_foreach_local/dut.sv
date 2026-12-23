class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, q[3];
  function new();
    foreach (q[i]) begin
      int k;
      k = i;
      q[i] = k;
    end
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
