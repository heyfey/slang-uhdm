module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    for (;r > 0;)
      while (r > 1) begin
        int t;
        t = r - 1;
        r = t;
      end
    return r;
  endfunction
  assign y = f(a);
endmodule
