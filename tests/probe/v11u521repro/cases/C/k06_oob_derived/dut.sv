package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class b;
    function int k(); return 1; endfunction
  endclass
  class c extends b;
    extern function int m(int x);
  endclass
  function int c::m(int x);
    return f(x) + 1;
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
