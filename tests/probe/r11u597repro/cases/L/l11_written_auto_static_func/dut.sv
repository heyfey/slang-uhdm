module dut(input int a, output int y);
  function int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      automatic int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
