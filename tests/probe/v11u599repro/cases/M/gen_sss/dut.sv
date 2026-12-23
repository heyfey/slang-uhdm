module top;
  if (1) begin : g
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, z;
  function new();
    x = 1;
    y = 2;
    z = 3;
  endfunction
endclass
  D o;
  initial o = new;
  end
endmodule
