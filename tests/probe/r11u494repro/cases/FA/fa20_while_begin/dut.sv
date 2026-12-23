module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    repeat (2) begin
      int w;
      w = r;
      r = w + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
