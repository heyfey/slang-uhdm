module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r) begin
      int t;
      t = r - 1;
      r = t;
    end else r = 1;
    return r;
  endfunction
  assign y = f(a);
endmodule
