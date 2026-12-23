module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r == 1) r = 1;
    else if (r == 2) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
