package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top(input int a, output int z);
  genvar i;
  for (i = 0; i < 3; i++) begin : g
    int w;
    assign w = p::c(a + i);
  end
  assign z = a;
endmodule
