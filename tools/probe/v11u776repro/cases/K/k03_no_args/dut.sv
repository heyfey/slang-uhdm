package p;
  function automatic int f (int x = 1, int y = 3); return x; endfunction
  function automatic int c (int x); return f(); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
