module dut(output int y);
  function automatic int f1(int x);
    int t;
    t = 1;
    return t + f2(x);
  endfunction
  function automatic int f2(int x);
    int t;
    t = 2;
    return t + f3(x);
  endfunction
  function automatic int f3(int x);
    int t;
    t = 3;
    return t + f4(x);
  endfunction
  function automatic int f4(int x);
    int t;
    t = 4;
    return t + f5(x);
  endfunction
  function automatic int f5(int x);
    int t;
    t = 5;
    return t + f6(x);
  endfunction
  function automatic int f6(int x);
    int t;
    t = 6;
    return t + f7(x);
  endfunction
  function automatic int f7(int x);
    int t;
    t = 7;
    return t + f8(x);
  endfunction
  function automatic int f8(int x);
    int t;
    t = 8;
    return t + f9(x);
  endfunction
  function automatic int f9(int x);
    int t;
    t = 9;
    return t + f10(x);
  endfunction
  function automatic int f10(int x);
    int t;
    t = 10;
    return t + f11(x);
  endfunction
  function automatic int f11(int x);
    int t;
    t = 11;
    return t + f12(x);
  endfunction
  function automatic int f12(int x);
    int t;
    t = 12;
    return t + f13(x);
  endfunction
  function automatic int f13(int x);
    int t;
    t = 13;
    return t + f14(x);
  endfunction
  function automatic int f14(int x);
    int t;
    t = 14;
    return t + f15(x);
  endfunction
  function automatic int f15(int x);
    int t;
    t = 15;
    return t + f16(x);
  endfunction
  function automatic int f16(int x);
    int t;
    t = 16;
    return t + f17(x);
  endfunction
  function automatic int f17(int x);
    int t;
    t = 17;
    return t + f18(x);
  endfunction
  function automatic int f18(int x);
    int t;
    t = 18;
    return t + f19(x);
  endfunction
  function automatic int f19(int x);
    int t;
    t = 19;
    return t + f20(x);
  endfunction
  function automatic int f20(int x);
    int t;
    t = 20;
    return t + x;
  endfunction
  assign y = f1(1);
endmodule
