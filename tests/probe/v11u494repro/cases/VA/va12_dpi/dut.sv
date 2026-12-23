module dut(input int a, output int y);
  import "DPI-C" function int cf(input int x);
  import "DPI-C" context task ct(input int x);
  export "DPI-C" function ef;
  function automatic int ef(int x);
    int t;
    t = x;
    return t;
  endfunction
  function automatic int g(int x);
    int u;
    u = cf(x);
    return u;
  endfunction
  assign y = g(a);
endmodule
