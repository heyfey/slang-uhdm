module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 9) if (r > 0) repeat (2) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
