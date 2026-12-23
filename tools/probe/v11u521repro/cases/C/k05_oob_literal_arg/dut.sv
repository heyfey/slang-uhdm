package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    extern function int m();
  endclass
  function int c::m();
    return f(5);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
