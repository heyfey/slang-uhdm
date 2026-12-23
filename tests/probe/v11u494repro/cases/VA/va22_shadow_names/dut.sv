module dut(input int a, output int y);
  int t;
  function automatic int f(int x);
    int t;
    t = x;
    begin
      int t;
      t = x + 1;
    end
    return t;
  endfunction
  function int g(int x);
    int t;
    t = x;
    begin
      int t;
      t = x + 2;
    end
    return t;
  endfunction
  assign y = f(a) + g(a);
endmodule
