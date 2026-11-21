module dut(input int a, output int y);
  function automatic int f(int x);
    string s;
    int u;
    s = "ab";
    u = 3;
    return u + x;
  endfunction
  assign y = f(a);
endmodule
