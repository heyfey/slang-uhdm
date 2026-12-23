package p;
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int h(int x);
    return g(x) + 1;
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
