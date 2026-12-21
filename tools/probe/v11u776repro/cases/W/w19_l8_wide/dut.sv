package p;
  function automatic int f (int x, logic [7:0] y = 16'hffff); return x + 1; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
