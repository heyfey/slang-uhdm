module dut(output int y);
  function automatic int ev(int n);
    int t;
    t = 1;
    if (n == 0) return t;
    return od(n - 1);
  endfunction
  function automatic int od(int n);
    int u;
    u = 0;
    if (n == 0) return u;
    return ev(n - 1);
  endfunction
  assign y = ev(4);
endmodule
