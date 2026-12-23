interface ifc;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
endinterface
module top(input int a, output int z); ifc i(); assign z = i.c(a); endmodule
