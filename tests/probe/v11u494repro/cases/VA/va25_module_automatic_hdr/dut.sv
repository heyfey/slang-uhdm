module automatic dut(input int a, output int y);
  function int f(int x);
    int t;
    begin
      int u;
      u = x;
      t = u;
    end
    return t;
  endfunction
  function automatic int g(int x);
    int v;
    v = x;
    return v;
  endfunction
  assign y = f(a) + g(a);
endmodule
