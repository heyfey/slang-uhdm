package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    begin : blk return f(x); end
  endfunction
endpackage
module top(input int a, output int z);
  assign z = p::c(a);
endmodule
