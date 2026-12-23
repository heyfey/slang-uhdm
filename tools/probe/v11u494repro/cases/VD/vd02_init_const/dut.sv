module dut(input int a, output int y);
  function automatic int f(int x);
    const int c = 3;
    int t = x;
    logic [3:0] l = 4'h1;
    begin
      int u = t;
      const int d = 2;
      t = u + d;
    end
    return t + c + l;
  endfunction
  assign y = f(a);
endmodule
