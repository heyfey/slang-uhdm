module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < 4; i++) begin
      int t;
      t = x + i;
      r += t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
