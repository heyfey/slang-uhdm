module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = 0;
    if (x > 0) begin
      int t;
      t = x + 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
