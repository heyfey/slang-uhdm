class C;
  int r;
  function void m(int a = 1, int b = 2); r = a + b; endfunction
  function int g(int a = 1, int b = 2); return a + b; endfunction
endclass
module top;
  C o;
  int x;
  initial begin
    o = new;
    o.m(, 5);
    x = o.g(, 3);
  end
endmodule
