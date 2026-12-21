module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  localparam int LP = (f(3));
  assign z = LP;
endmodule
