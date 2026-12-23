module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 5) r = 1;
    else if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    else r = 2;
    return r;
  endfunction
  assign y = f(a);
endmodule
