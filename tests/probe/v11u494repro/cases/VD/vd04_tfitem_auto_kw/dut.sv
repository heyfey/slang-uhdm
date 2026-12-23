module dut(input int a, output int y);
  function static int f;
    input int x;
    automatic int t;
    int u;
    t = x;
    u = t;
    f = u;
  endfunction
  function int g;
    input int x;
    static int s;
    int w [2];
    w[0] = x;
    s = w[0];
    g = s;
  endfunction
  assign y = f(a) + g(a);
endmodule
