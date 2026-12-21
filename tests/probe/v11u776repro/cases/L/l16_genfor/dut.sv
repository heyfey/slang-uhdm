module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  genvar i;
  for (i = 0; i < 3; i++) begin : g
    int w;
    assign w = (f(a + i));
  end
  assign z = a;
endmodule
