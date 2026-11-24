package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    int v;
    extern function int m();
  endclass
  function int c::m();
    return f(v);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
