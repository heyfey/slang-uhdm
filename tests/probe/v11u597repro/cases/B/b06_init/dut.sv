module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t = 5;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
