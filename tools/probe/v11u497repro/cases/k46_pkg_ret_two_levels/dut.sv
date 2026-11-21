package p;
  function automatic int g(int x);
    int t;
    t = 5;
    if (x > 0) return t;
    return 3;
  endfunction
  function automatic int h(int x);
    return g(x) + g(x - 2);
  endfunction
endpackage
module dut(output int y);
  assign y = p::h(1);
endmodule
