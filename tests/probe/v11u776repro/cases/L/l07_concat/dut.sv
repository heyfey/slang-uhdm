module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  logic [63:0] w;
  assign w = {(f(a)), 32'd0};
  assign z = a;
endmodule
