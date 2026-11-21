package p;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
endpackage
module dut(input int a, output int y);
  import p::*;
  assign y = f(a);
endmodule
