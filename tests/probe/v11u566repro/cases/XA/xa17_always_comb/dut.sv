module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  int x, y, z;
  always_comb y = f(, x);
  always_comb begin
    z = f(, y);
  end
endmodule
