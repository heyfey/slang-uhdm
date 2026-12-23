package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  task automatic t (output int o, input int x); int v = f(x); o = v; endtask
endpackage
module top; int r; initial p::t(r, 1); endmodule
