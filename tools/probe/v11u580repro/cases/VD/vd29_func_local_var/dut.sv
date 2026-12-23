// § unitPortDimBind580 — GAP (A): golden binds a $unit dimension ref here, the law does not
parameter int N = 2;
module top(input int x, output int b);
  function automatic int f(input int v);
    int t [N];
    t[0] = v;
    return t[0];
  endfunction
  assign b = f(x);
endmodule
