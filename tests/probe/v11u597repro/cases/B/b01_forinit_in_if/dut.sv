module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      for (int i = 0; i < 2; i++) r = r + i;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
