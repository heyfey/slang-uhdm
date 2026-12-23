package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    function int m(int x);
      int r;
      r = f(x);
      return r;
    endfunction
  endclass
endpackage
module dut(output int y);
  assign y = 1;
endmodule
