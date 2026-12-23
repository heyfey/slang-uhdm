module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 5) r = 1;
    else if (r > 0) r = 3;
    else begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
