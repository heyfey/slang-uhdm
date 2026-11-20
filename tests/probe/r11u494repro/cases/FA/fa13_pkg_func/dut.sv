package p;
  function automatic int f(int x);
    int t;
    t = x + 1;
    return t;
  endfunction
  function int g(int x);
    int t;
    t = x + 2;
    return t;
  endfunction
endpackage
module dut(input int a, output int y);
  assign y = p::f(a) + p::g(a);
endmodule
