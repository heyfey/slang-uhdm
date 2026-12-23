module dut(output int y);
  function automatic int f(int x);
    int a [3];
    int t;
    t = 0;
    foreach (a[i]) a[i] = i;
    t = 4;
    return t;
  endfunction
  assign y = f(3);
endmodule
