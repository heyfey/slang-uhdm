module sub(input int i, output int o); assign o = i; endmodule
module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  sub u(.i((f(a))), .o(z));
endmodule
