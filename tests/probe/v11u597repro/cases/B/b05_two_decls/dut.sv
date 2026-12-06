module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t = 1, u;
      u = t;
      r = u;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
