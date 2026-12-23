module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) assume (r != 3) else begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
