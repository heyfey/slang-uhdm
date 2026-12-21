module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  wire [31:0] w = (f(a));
  assign z = w;
endmodule
