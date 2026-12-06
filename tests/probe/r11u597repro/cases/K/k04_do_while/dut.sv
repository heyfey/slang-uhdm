module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    do begin
      int t;
      t = r - 1;
      r = t;
    end while (r > 0);
    return r;
  endfunction
  assign y = f(a);
endmodule
