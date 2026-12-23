package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    function int m(int x);
      if (x > 0) return f(x);
      return 0;
    endfunction
  endclass
endpackage
module dut(output int y);
  assign y = 1;
endmodule
