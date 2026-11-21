module dut(output int y);
  function automatic int f1(int x1);
    int v1;
    v1 = 1;
    return v1 + f2(x1);
  endfunction
  function automatic int f2(int x2);
    int v2;
    v2 = 2;
    return v2 + f3(x2);
  endfunction
  function automatic int f3(int x3);
    int v3;
    v3 = 3;
    return v3 + f4(x3);
  endfunction
  function automatic int f4(int x4);
    int v4;
    v4 = 4;
    return v4 + f5(x4);
  endfunction
  function automatic int f5(int x5);
    int v5;
    v5 = 5;
    return v5 + f6(x5);
  endfunction
  function automatic int f6(int x6);
    int v6;
    v6 = 6;
    return v6 + x6;
  endfunction
  assign y = f1(1);
endmodule
