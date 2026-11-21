module dut(output int y);
  function automatic int f1(int x);
    int t;
    t = 1;
    return t + f2(x) + f2(x + 1);
  endfunction
  function automatic int f2(int x);
    int t;
    t = 1;
    return t + f3(x) + f3(x + 1);
  endfunction
  function automatic int f3(int x);
    int t;
    t = 1;
    return t + f4(x) + f4(x + 1);
  endfunction
  function automatic int f4(int x);
    int t;
    t = 1;
    return t + f5(x) + f5(x + 1);
  endfunction
  function automatic int f5(int x);
    int t;
    t = 1;
    return t + f6(x) + f6(x + 1);
  endfunction
  function automatic int f6(int x);
    int t;
    t = 1;
    return t + f7(x) + f7(x + 1);
  endfunction
  function automatic int f7(int x);
    int t;
    t = 1;
    return t + f8(x) + f8(x + 1);
  endfunction
  function automatic int f8(int x);
    int t;
    t = 1;
    return t + f9(x) + f9(x + 1);
  endfunction
  function automatic int f9(int x);
    int t;
    t = 1;
    return t + f10(x) + f10(x + 1);
  endfunction
  function automatic int f10(int x);
    int t;
    t = 1;
    return t + f11(x) + f11(x + 1);
  endfunction
  function automatic int f11(int x);
    int t;
    t = 1;
    return t + f12(x) + f12(x + 1);
  endfunction
  function automatic int f12(int x);
    int t;
    t = 1;
    return t + f13(x) + f13(x + 1);
  endfunction
  function automatic int f13(int x);
    int t;
    t = 1;
    return t + f14(x) + f14(x + 1);
  endfunction
  function automatic int f14(int x);
    int t;
    t = 1;
    return t + x;
  endfunction
  assign y = f1(1);
endmodule
