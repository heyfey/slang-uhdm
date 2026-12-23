program dut(input int a);
  int y;
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  initial y = f(a);
endprogram
