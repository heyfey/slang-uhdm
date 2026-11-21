module dut(output int y);
  function automatic int f(int x);
    int t, u;
    t = $clog2(x);
    u = 5;
    if (t > 1) u = 6;
    return u;
  endfunction
  assign y = f(8);
endmodule
